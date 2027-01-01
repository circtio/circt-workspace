// SPDX-License-Identifier: MIT
// node spec/examples/altair8800/compare.mjs [--candidate DIR] [--reference DIR]
// By default a second instance sees a budget of one board clock at a time.
// An optional reference directory supplies a separately built, unbatched RTL model.
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
import { parseArgs } from 'node:util';
import { load } from '../../../examples/common/retro/check-timing.mjs';

const installed = fileURLToPath(new URL('../../../packages/circt-web/assets/pkg/', import.meta.url));
const { values } = parseArgs({ options: {
  candidate: { type: 'string', default: installed }, reference: { type: 'string' }
}});
const board = await load(values.candidate, 'altair8800');
const ref = await load(values.reference ?? values.candidate, 'altair8800');
const STOP = 1 << 16, RUN = 1 << 17, STEP = 1 << 18, EXAMINE = 1 << 20, NEXT = 1 << 21;
const DEPOSIT = 1 << 22, DEPOSIT_NEXT = 1 << 23, RESET = 1 << 24, TURBO = 1 << 28;
let ticks = 0, probes = 0;

function input(word) {
  board.input(word);
  ref.input(word);
}

function advance(n) {
  assert.equal(board.run(n), n);
  if (values.reference) {
    assert.equal(ref.run(n), n);
  } else {
    for (let i = 0; i < n; i++) assert.equal(ref.run(1), 1);
  }
  const pins = board.pins();
  ticks += n;
  ++probes;
  assert.equal(pins.cycles, ticks);
  assert.equal(pins.status, 0);
  assert.deepEqual(pins, ref.pins(), 'pins at ' + ticks);
  assert(board.panel().equals(ref.panel()), 'UART at ' + ticks);
  assert(board.memory(65536).equals(ref.memory(65536)), 'RAM at ' + ticks);
  return pins;
}

function queue(...actions) {
  for (const [word] of actions) input(word);
  // Each command is held for 11 ms and released for 11 ms at 27 MHz.
  // Probe the ninth debounce sample, panel write and PC load, the 8080's
  // 22-clock enables and the exact release and queue boundaries.
  for (const [word, expected] of actions) {
    let last = 0, pins;
    for (const at of [31, 63, 64, 242999, 243001, 243002, 243003, 243004, 243026, 243177,
                      296999, 297000, 297001, 593999, 594000]) {
      pins = advance(at - last);
      last = at;
    }
    assert.equal(pins.switches, word & 0xffff, 'queued switches at ' + ticks);
    for (const [pin, value] of Object.entries(expected)) {
      assert.equal(pins[pin], value, pin + ' at ' + ticks);
    }
  }
}

try {
  board.reset();
  ref.reset();
  // Change the switches during the 74HC165 parallel load and again near its clock.
  advance(21);
  input(0xa55a);
  advance(63);
  input(0x5aa5);
  assert.equal(advance(297000 - 84).switches, 0x5aa5);
  advance(297000);

  const base = 0x2000;
  const program = [
    0x3e, 0x5a, 0x32, 0x34, 0x12, // MVI A,5A / STA 1234
    0x3c, 0x32, 0x35, 0x12,       // INR A / STA 1235
    0xd3, 0xff, 0xd3, 0x11,       // OUT FF (lamps) / OUT 11 (serial)
    0xc3, 0x00, 0x20              // JMP 2000
  ];
  queue([STOP, { stopped: 1 }], [EXAMINE | base, { pc: base }],
    ...program.map((byte, i) => [(i ? DEPOSIT_NEXT : DEPOSIT) | byte, { pc: base + i }]));
  assert.deepEqual([...board.memory(program.length, base)], program);

  queue([EXAMINE | base, { pc: base }], [STEP, { pc: base + 2 }], [STEP, { pc: base + 5 }]);
  assert.equal(board.memory(1, 0x1234)[0], 0x5a);
  queue([TURBO, { turbo: 1 }], [STEP, { pc: base + 6 }], [STEP, { pc: base + 9 }]);
  assert.equal(board.memory(1, 0x1235)[0], 0x5b);
  queue([STEP, { lamps: 0x5b }], [STEP, { tx: 0x5b, framing: 0 }], [STEP, { pc: base }],
    [RUN, { stopped: 0 }], [STOP, { stopped: 1 }], [EXAMINE | 0xffff, { pc: 0xffff }],
    // HLT at FFFF and wrap the panel's examine address with NEXT.
    [DEPOSIT | 0x76, { pc: 0xffff }], [STEP, { stopped: 1, pc: 0 }], [NEXT, { pc: 0 }],
    [RESET, { stopped: 0, turbo: 1 }], [TURBO, { turbo: 0 }]);
  console.log('Altair 8800 matched across ' + ticks + ' clocks and ' + probes + ' checkpoints');
} finally {
  board.close();
  ref.close();
}
