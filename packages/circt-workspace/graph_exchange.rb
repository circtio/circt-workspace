# frozen_string_literal: true

# Exercise each binding against its own native build. A snapshot refers to
# the exact serialized graph, including locations, so transfer both together.
require 'circt/graph_interpreter'
require 'json'
require 'open3'
require_relative '../circt-rb/test/graph_vectors'

js = ARGV.first || File.expand_path('../circt-js', __dir__)
node = <<~'JS'
  import assert from 'node:assert/strict';
  import { readFileSync } from 'node:fs';
  import { elaborate, openGraph } from '@circt/circt';
  import { RAM } from './test/generators.mjs';

  const { graph, snapshot } = JSON.parse(readFileSync(0, 'utf8'));
  const nested = openGraph(graph);
  const bank = elaborate(RAM);
  const memory = openGraph(bank);
  try {
    nested.restore(snapshot);
    assert.equal(nested.peek('result.0'), 19n);
    assert.equal(nested.peek('result.1'), 247n);
    // The clock was already high. Committing again must not sample new data.
    nested.poke('data.0', 65).commit();
    assert.equal(nested.readRegister('left.saved'), 19n);
    nested.step();
    assert.equal(nested.peek('result.0'), 65n);
    memory.poke('address', 2).poke('data', 243).poke('write', 1).step();
    process.stdout.write(JSON.stringify({ nested: nested.snapshot(), bank, memory: memory.snapshot() }));
  } finally {
    memory.close();
    nested.close();
  }
JS

graph = GraphVectors::Nested.elaborate.native_graph
reply = CIRCT::GraphInterpreter.open(graph) do |sim|
  sim.poke('data.0', 19).poke('data.1', 247).poke('clock', 1).commit
  payload = JSON.generate(graph: graph, snapshot: sim.snapshot)
  output, error, status = Open3.capture3({'CIRCT_GRAPH_LIBRARY' => nil}, 'node', '--input-type=module',
                                         '-e', node, chdir: js, stdin_data: payload)
  abort "Node failed to resume the Ruby session\n#{error}" unless status.success?
  response = JSON.parse(output)
  sim.restore(response.fetch('nested'))
  raise 'Lost register state on return from Node' unless sim.run == {'result.0' => 65, 'result.1' => 247}
  response
end

CIRCT::GraphInterpreter.open(reply.fetch('bank')) do |sim|
  sim.restore(reply.fetch('memory'))
  raise 'Lost a memory write or unknown word' unless sim.read_memory('bank', count: 4) == [nil, nil, 243, nil]
  sim.step(inputs: {address: 0, data: 8})
  raise 'Lost input state' unless sim.read_memory('bank', count: 4) == [8, nil, 243, nil]
end
puts 'Resumed Ruby and Node snapshots across independent processes, including clock, register, input and RAM state.'

# Park the JavaScript CPU8 just after fetching the immediate operand.
# Compare a continuation in Ruby with the uninterrupted board, including
# every register and internal clock level. RAM is external to the graph.
program = [0xa0, 42, 0xf0]
cpu8 = <<~'JS'
  import assert from 'node:assert/strict';
  import { readFileSync } from 'node:fs';
  import { elaborate } from '@circt/circt';
  import { CPU, Harness } from './cpu8/index.mjs';

  const board = new Harness({ memoryContents: JSON.parse(readFileSync(0, 'utf8')) });
  try {
    for (let i = 0; i < 4; i++) board.tick();
    assert.equal(board.cpu.peek('clk'), 1n);
    assert.equal(board.acc, 0);
    const snapshot = board.cpu.snapshot();
    for (let i = 0; i < 3; i++) board.tick();
    assert.deepEqual([board.pc, board.acc, board.halted], [2, 42, true]);
    process.stdout.write(JSON.stringify({ graph: elaborate(CPU), snapshot, final: board.cpu.snapshot() }));
  } finally {
    board.close();
  }
JS

examples = File.expand_path('../circt-js-examples', js)
output, error, status = Open3.capture3({'CIRCT_GRAPH_LIBRARY' => nil}, 'node', '--input-type=module',
                                       '-e', cpu8, chdir: examples, stdin_data: JSON.generate(program))
abort "Node failed to run CPU8\n#{error}" unless status.success?
cpu = JSON.parse(output)
CIRCT::GraphInterpreter.open(cpu.fetch('graph')) do |sim|
  sim.restore(cpu.fetch('snapshot')).commit
  raise 'Restoring a high clock executed the instruction early' unless sim.peek(:acc_out) == 0

  3.times do
    sim.poke(:mem_data_in, program.fetch(sim.peek(:mem_addr))).poke(:clk, 0).commit
    sim.poke(:clk, 1).commit
  end
  raise 'CPU8 state diverged after handoff from Node to Ruby' unless sim.snapshot == cpu.fetch('final')
end
puts 'Resumed a JavaScript CPU8 instruction in Ruby and matched all state at halt.'
