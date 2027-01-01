// SPDX-License-Identifier: MIT
// Exercise compiled historical boards directly. Compare optional older binaries
// at irregular boundaries, including a change of input between adjacent clocks.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parseArgs } from 'node:util';

const installed = resolve(dirname(fileURLToPath(import.meta.url)), '../../../packages/circt-web/assets');
const boards = {
  // Board ticks per real second. The HP uses an instruction-count calibration.
  // The Altair uses its actual FPGA clock, including UART and panel timing.
  atari2600: [315e6 / 88 / 3 * 4, 1, [0, 2, 0, 16, 1, 17, 32, 64, 0]],
  apollo: [50e6, 1, []],
  pdp1: [50e6, 1, [1, 2, 16, 0, 3, 16, 1, 0]],
  i4004: [750000, 1024, []],
  ym2151: [3579545, 1, []],
  hp35: [3500 * 115610 / 56262, 4, [0o65, 0o77, 0o34, 0o27]],
  altair8800: [27e6, 1, [
    0xa500, 0x10000, 0x108000, 0x40003e, 0x80005a, 0x8000d3, 0x8000ff, 0x800076,
    0x108000, 0x40000, 0x40000, 0x20000, 0x10000000, 0x1000000, 0x10000000
  ]]
};

export async function load(folder, id, memorySize = 65536) {
  const { instance } = await WebAssembly.instantiate(readFileSync(join(folder, id + '_verilator.wasm')), {
    env: { emscripten_notify_memory_growth() {} },
    wasi_snapshot_preview1: {
      proc_exit: code => { throw Error('simulator exited ' + code); },
      clock_time_get: () => 0, fd_write: () => 8, fd_read: () => 8, fd_close: () => 8,
      fd_seek: () => 8, environ_sizes_get: () => 0, environ_get: () => 0
    }
  });
  const w = instance.exports;
  w._initialize?.();
  const p = w.sim_create(0, 0, 0, 0);
  const bytes = (ptr, n) => Buffer.from(w.memory.buffer, ptr, n);
  const size = w.sim_blob(p, 1, 0, 0);
  const capacity = Math.max(4, size, memorySize);
  const scratch = w.sim_wasm_alloc(capacity);
  w.sim_blob(p, 1, scratch, size);
  const names = bytes(scratch, size).toString().split(',');
  const pins = () => Object.fromEntries(names.map((name, i) => {
    assert(w.sim_signal(p, 4, 0, i, 0, scratch));
    return [name, bytes(scratch, 4).readUInt32LE()];
  }));
  return {
    pins,
    reset() { assert(w.processor_reset(p, 0)); },
    input(n) { w.retro_input(p, n); },
    run(n, interactive = 0) { return w.processor_run(p, n, interactive) >>> 0; },
    panel() { return bytes(w.retro_panel(p), w.retro_size(p)); },
    memory(n, offset = 0) {
      assert(n <= capacity);
      assert.equal(w.runner_mem(p, 1, 0, offset, scratch, n, 0), n);
      return bytes(scratch, n);
    },
    close() { w.sim_wasm_dealloc(scratch, capacity); w.sim_destroy(p); }
  };
}

function compare(id, current, original, meta, inputs) {
  let windows = 0, seed = 43;
  const both = [current, original];
  function probe(n, interactive = 0) {
    const ran = current.run(n, interactive);
    assert.equal(ran, original.run(n, interactive), id + ' progress');
    const pins = current.pins();
    assert.deepEqual(pins, original.pins(), id + ' at ' + pins.cycles);
    assert(current.panel().equals(original.panel()), id + ' panel at ' + pins.cycles);
    if ((++windows % 13) === 0 || pins.status || n >= 10000) {
      const length = meta.memory.addressSpace;
      assert(current.memory(length).equals(original.memory(length)), id + ' RAM at ' + pins.cycles);
    }
  }
  for (const b of both) b.reset();
  for (let i = 0; i < 300; ++i) probe(1);
  const limit = id === 'apollo' ? meta.run * 2 : meta.run;
  let tick = 300;
  while (tick < limit) {
    seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0;
    const n = Math.min(limit - tick, 1 + seed % Math.max(2, Math.floor(limit / 180)));
    probe(n);
    tick += n;
  }
  for (const b of both) b.reset();
  probe(meta.batch + 17, 1);
  for (const input of inputs) {
    for (const b of both) b.input(input);
    probe(1);
    for (const n of [2, 3, 17, 32, 63, 64, 233, 234, 235, 27001]) probe(n);
    if (id === 'altair8800') probe(600000);
    if (id === 'atari2600') probe(79008);
  }
  probe(meta.run);
  return windows;
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const { positionals, values } = parseArgs({ allowPositionals: true, options: {
    candidate: { type: 'string', default: join(installed, 'pkg') },
    reference: { type: 'string' },
    trials: { type: 'string', default: '5' },
    'require-realtime': { type: 'boolean' }
  }});
  const trials = Number(values.trials);
  assert(Number.isInteger(trials) && trials > 0 && trials <= 100);

  for (const id of positionals.length ? positionals : Object.keys(boards)) {
    assert(Object.hasOwn(boards, id), 'unknown benchmark ' + id);
    const [requiredHz, reps, inputs] = boards[id];
    const meta = JSON.parse(readFileSync(join(installed, 'processors', id, 'provenance.json')));
    const sim = await load(values.candidate, id, meta.memory.addressSpace);
    let checked = 0;
    if (values.reference) {
      const reference = await load(values.reference, id, meta.memory.addressSpace);
      checked = compare(id, sim, reference, meta, inputs);
      reference.close();
    }
    // Continuous boards must consume the *entire* budget even when the
    // final tick has no effect on the panel. Finite demos stop earlier.
    const expected = meta.checks.cycles ?? (id === 'ym2151'
      ? 256 + 64 * meta.checks.samples : meta.run);
    const rates = [];
    for (let pass = 0; pass <= trials; ++pass) {
      let elapsed = 0, ticks = 0;
      for (let i = 0; i < reps; ++i) {
        sim.reset();
        const t = performance.now();
        ticks += sim.run(meta.run);
        elapsed += performance.now() - t;
      }
      const actual = sim.pins();
      let hash = 2166136261;
      for (const b of sim.panel()) hash = Math.imul(hash ^ b, 16777619) >>> 0;
      actual.panel_fnv = hash;
      for (const [pin, v] of Object.entries(meta.checks)) assert.equal(actual[pin], v, id + ' ' + pin);
      assert.equal(actual.status, meta.checks.status ?? 0, id + ' status');
      assert.equal(actual.cycles, expected, id + ' cycles');
      assert.equal(ticks, expected * reps, id + ' total ticks');
      if (pass) rates.push(ticks * 1000 / elapsed);
    }
    rates.sort((a, b) => a - b);
    const median = (rates[Math.floor(trials / 2)] + rates[Math.floor((trials - 1) / 2)]) / 2;
    console.log(JSON.stringify({ id, checked, requiredHz: Math.ceil(requiredHz), boardHz: Math.round(median),
      speed: +(median / requiredHz).toFixed(5), trialsHz: rates.map(Math.round) }));
    if (values['require-realtime'] && median < requiredHz) process.exitCode = 1;
    sim.close();
  }
}
