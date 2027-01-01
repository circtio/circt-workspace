// SPDX-License-Identifier: MIT
// Exercise the very same standalone module that runs on the worker.
import fs from 'node:fs';
import zlib from 'node:zlib';
import { parseArgs } from 'node:util';
const { positionals: [wasm, meta], values } = parseArgs({
  allowPositionals: true,
  options: { cycles: { type: 'string' }, input: { type: 'string' }, panel: { type: 'string' },
             png: { type: 'string' }, wav: { type: 'string' }, rom: { type: 'string' }, twice: { type: 'boolean' } }
});
const { run, video, sampleRate } = JSON.parse(fs.readFileSync(meta));
if (values.png && !video) throw Error('This machine has no video output');
if (values.wav && !sampleRate) throw Error('This machine has no PCM output');

// Encode the untouched framebuffer at the display's native resolution.
// The point plotter exports one byte per pixel, the other boards export RGBA.
function png(frame, [width, height]) {
  const stride = frame.length / height;
  if (stride !== width && stride !== width * 4) throw Error('Bad frame dimensions');
  if (!zlib.crc32) throw Error('Saving PNGs requires Node 22 or Bun');
  function chunk(name, bytes) {
    const buffer = Buffer.alloc(12 + bytes.length);
    buffer.writeUInt32BE(bytes.length);
    buffer.write(name, 4);
    buffer.set(bytes, 8);
    buffer.writeUInt32BE(zlib.crc32(buffer.subarray(4, -4)), bytes.length + 8);
    return buffer;
  }
  const header = Buffer.alloc(13);
  header.writeUInt32BE(width);
  header.writeUInt32BE(height, 4);
  header[8] = 8;
  header[9] = stride === width ? 0 : 6;
  const scan = Buffer.alloc(frame.length + height);
  for (let y = 0; y < height; y++) {
    scan.set(frame.subarray(y * stride, (y + 1) * stride), y * (stride + 1) + 1);
  }
  return Buffer.concat([Buffer.from('89504e470d0a1a0a', 'hex'), chunk('IHDR', header),
    chunk('IDAT', zlib.deflateSync(scan)), chunk('IEND', [])]);
}

function wave(frame, samples, rate) {
  const header = Buffer.alloc(44);
  header.write('RIFF');
  header.writeUInt32LE(36 + samples * 4, 4);
  header.write('WAVEfmt ', 8);
  header.writeUInt32LE(16, 16);
  header.writeUInt16LE(1, 20); // integer PCM
  header.writeUInt16LE(2, 22);
  header.writeUInt32LE(rate, 24);
  header.writeUInt32LE(rate * 4, 28);
  header.writeUInt16LE(4, 32);
  header.writeUInt16LE(16, 34);
  header.write('data', 36);
  header.writeUInt32LE(samples * 4, 40);
  return Buffer.concat([header, frame.subarray(0, samples * 4)]);
}
const cycles = Number(values.cycles ?? run);
const input = Number(values.input ?? 0);
if (![cycles, input].every(n => Number.isInteger(n) && n >= 0 && n <= 0xffffffff))
  throw Error('Expected unsigned 32-bit cycles/input');
const { instance } = await WebAssembly.instantiate(fs.readFileSync(wasm), {
  env: { emscripten_notify_memory_growth() {} },
  wasi_snapshot_preview1: {
    proc_exit: code => { throw Error('Simulator exited with code ' + code); },
    clock_time_get: () => 0, fd_write: () => 8, fd_read: () => 8, fd_close: () => 8, fd_seek: () => 8,
    environ_sizes_get: () => 0, environ_get: () => 0
  }
});
const m = instance.exports;
m._initialize?.();
const p = m.sim_create(0, 0, 0, 0);
const bytes = (ptr, size) => new Uint8Array(m.memory.buffer, ptr, size);
const len = m.sim_blob(p, 1, 0, 0);
const ptr = m.sim_wasm_alloc(len + 4);
m.sim_blob(p, 1, ptr, len);
const names = new TextDecoder().decode(bytes(ptr, len)).split(',');
function sample() {
  if (!m.processor_reset(p, 0)) throw Error('Reset failed');
  if (values.rom) {
    if (fs.statSync(values.rom).size > 8388608) throw Error('Image exceeds 8 MiB');
    const rom = fs.readFileSync(values.rom);
    const data = m.sim_wasm_alloc(rom.length);
    bytes(data, rom.length).set(rom);
    const ok = m.retro_load(p, data, rom.length);
    m.sim_wasm_dealloc(data, rom.length);
    if (!ok) throw Error('Unsupported ROM');
  }
  if (input) m.retro_input(p, input);
  m.processor_run(p, cycles, 0);
  const frame = bytes(m.retro_panel(p), m.retro_size(p));
  if (values.panel) fs.writeFileSync(values.panel, frame);
  let hash = 2166136261;
  for (const byte of frame) hash = Math.imul(hash ^ byte, 16777619);
  const result = { panel_fnv: hash >>> 0 };
  names.forEach((name, i) => {
    if (!m.sim_signal(p, 4, 0, i, 0, ptr)) throw Error('Unknown pin ' + name);
    result[name] = new DataView(m.memory.buffer).getUint32(ptr, true);
  });
  if (values.png) fs.writeFileSync(values.png, png(frame, video));
  if (values.wav) fs.writeFileSync(values.wav, wave(frame, result.samples, sampleRate));
  if (result.status > 1) process.exitCode = 1;
  return JSON.stringify(result);
}
const first = sample();
if (values.twice && sample() !== first) throw Error('Reset produced a different result');
console.log(first);
m.sim_wasm_dealloc(ptr, len + 4);
m.sim_destroy(p);
