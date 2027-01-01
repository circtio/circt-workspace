"""Train or audit the bias-free INT8 classifier. No training tools are needed to run it."""
import argparse
from hashlib import sha256
from pathlib import Path

import numpy as np
import torch
from torch import nn
from torch.nn import functional as F


# The Keras copy of Yann LeCun, Corinna Cortes and Christopher Burges' MNIST.
SHA256 = "731c5ac602752760c8e48fbffcf8c3b850d9dc2a2aedcf2cc48468fc17b673d1"
# Input channels, output channels, square kernel, stride.
LAYERS = [(1, 8, 5, 1), (8, 16, 4, 2), (16, 16, 3, 1), (16, 24, 3, 2), (24, 10, 4, 1)]
BATCH = 256


def augment(x):
    """Vary position, tilt and stroke size using only the training split."""
    angle, scale, skew, dx, dy = torch.rand(5, len(x)) * 2 - 1
    angle *= 0.20
    scale = 1 + 0.13 * scale
    a, b = scale * angle.cos(), scale * angle.sin()
    transform = torch.stack((a, b + 0.12 * skew, dx / 7, -b, a, dy / 7), 1)
    grid = F.affine_grid(transform.view(-1, 2, 3), x.shape, align_corners=False)
    return F.grid_sample(x, grid, align_corners=False)


def train(x, y):
    torch.manual_seed(417)
    x = (x >> 1).float() / 127
    layers = []
    for i, (cin, cout, k, stride) in enumerate(LAYERS):
        conv = nn.Conv2d(cin, cout, k, stride, bias=False)
        nn.init.kaiming_normal_(conv.weight)
        layers.append(conv)
        if i < len(LAYERS) - 1:
            layers.append(nn.ReLU())
            if i >= 2:
                layers.append(nn.Dropout2d(0.12))
    net = nn.Sequential(*layers)
    opt = torch.optim.AdamW(net.parameters(), lr=0.002)
    epochs = 24
    schedule = torch.optim.lr_scheduler.OneCycleLR(
        opt, 0.003, epochs=epochs, steps_per_epoch=(len(x) + BATCH - 1) // BATCH, pct_start=0.15)
    for epoch in range(epochs):
        correct = 0
        for ids in torch.randperm(len(x)).split(BATCH):
            output = net(augment(x[ids])).flatten(1)
            loss = F.cross_entropy(output, y[ids])
            opt.zero_grad()
            loss.backward()
            opt.step()
            schedule.step()
            correct += (output.detach().argmax(1) == y[ids]).sum().item()
        print(f"Epoch {epoch + 1:2d}   {correct}/{len(x)} augmented training digits", flush=True)
    return [m.weight.detach() for m in net if isinstance(m, nn.Conv2d)]


def dot(x, weight, i):
    # Integer operands. Even the worst partial sum (384 * 128 * 128)
    # fits exactly in the 24-bit significand of an IEEE binary32 number.
    acc = F.conv2d(x, weight, stride=LAYERS[i][3])
    return acc.relu() if i + 1 < len(LAYERS) else acc


def shift(acc, bits):
    # SDP rounds ties away from zero, then saturates to a signed byte.
    return (acc.sign() * ((acc.abs() + (1 << (bits - 1))) / (1 << bits)).floor()).clamp(-128, 127)


def quantize(weights, images):
    x = (images[:2048] >> 1).float()
    model = []
    for i, w in enumerate(weights):
        weight = (w * (127 / w.abs().max())).round()
        acc = dot(x, weight, i)
        # Calibrate on training examples only, retaining the full signed
        # range on all but the largest activations.
        peak = acc.abs().flatten(1).amax(1).quantile(0.995).item()
        bits = max(1, round(np.log2(peak / 120)))
        model.append((weight, bits))
        x = shift(acc, bits)
    return model


def write(path, data, columns):
    values = np.asarray(data, dtype=np.int32).reshape(-1)
    with path.open("w", encoding="ascii", newline="\n") as f:
        for i in range(0, len(values), columns):
            f.write(",".join(map(str, values[i:i + columns])) + ",\n")


def read(path):
    return np.array([int(v) for v in path.read_text("ascii").strip().rstrip(",").split(",")])


def load(root):
    weights = read(root / "weights.inc")
    shifts = read(root / "shifts.inc")
    if len(shifts) != len(LAYERS) or not np.all((0 < shifts) & (shifts <= 31)):
        raise ValueError("Invalid SDP shifts")
    if not np.all((-128 <= weights) & (weights <= 127)):
        raise ValueError("Invalid INT8 weights")
    model = []
    for (cin, cout, k, _), bits in zip(LAYERS, shifts):
        size = cin * cout * k * k
        w = torch.tensor(weights[:size], dtype=torch.float32).reshape(cout, cin, k, k)
        model.append((w, int(bits)))
        weights = weights[size:]
    if len(weights):
        raise ValueError("Trailing weights")
    return model


def evaluate(model, images):
    x = (images >> 1).float()
    for i, (weight, bits) in enumerate(model):
        x = shift(dot(x, weight, i), bits)
    return x.flatten(1).to(torch.int8)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("dataset", type=Path, help="Keras mnist.npz")
    parser.add_argument("directory", type=Path, help="directory of C++ initializer files")
    parser.add_argument("--train", action="store_true", help="train and write a new directory before evaluating")
    parser.add_argument("--vectors", type=Path, help="write raw test images, labels and expected INT8 scores to a new directory")
    args = parser.parse_args()
    if sha256(args.dataset.read_bytes()).hexdigest() != SHA256:
        parser.error("expected the original Keras mnist.npz")
    torch.set_num_threads(1)
    torch.use_deterministic_algorithms(True)
    root = args.directory
    with np.load(args.dataset, allow_pickle=False) as data:
        if args.train:
            root.mkdir(parents=True, exist_ok=False)
            train_x = torch.from_numpy(data["x_train"])[:, None]
            weights = train(train_x, torch.from_numpy(data["y_train"]).long())
            model = quantize(weights, train_x)
            write(root / "weights.inc", torch.cat([w.flatten() for w, _ in model]), 24)
            write(root / "shifts.inc", [s for _, s in model], len(model))
        images, labels = data["x_test"], data["y_test"]
    ids = [np.flatnonzero(labels == i)[0] for i in range(10)]
    if args.train:
        write(root / "images.inc", images[ids], 28)
        write(root / "indices.inc", ids, 10)
    np.testing.assert_array_equal(read(root / "indices.inc"), ids)
    np.testing.assert_array_equal(read(root / "images.inc"), images[ids].flatten())
    model = load(root)
    print("SDP shifts", [b for _, b in model])
    scores = torch.cat([evaluate(model, x) for x in torch.from_numpy(images)[:, None].split(BATCH)])
    correct = (scores.argmax(1).numpy() == labels).sum()
    print(f"INT8 test accuracy {correct}/{len(labels)} ({correct / len(labels):.2%})")
    for i, index in enumerate(ids):
        print(f"Digit {i}   test[{index}]   {scores[index].tolist()}")
    print("Test scores SHA-256", sha256(scores.numpy().tobytes()).hexdigest())
    if args.vectors:
        args.vectors.mkdir(parents=True, exist_ok=False)
        images.tofile(args.vectors / "images.bin")
        labels.tofile(args.vectors / "labels.bin")
        scores.numpy().tofile(args.vectors / "scores.bin")


if __name__ == "__main__":
    main()
