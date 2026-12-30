// The spec supplies the standard CPU pin table and generated runner ABI.
// Drive two distinct writes in one clock, which normal CPU code cannot force.
void Model::eval() {
  if (!pins[P_avm_write]) return;
  const bool high = pins[P_clk];
  pins[P_avm_byteenable] = high ? 10 : 5;
  pins[P_avm_writedata] = high ? 0x55112233 : 0xffffffff;
}

int main() {
  Model cpu{};
  cpu.reset();
  cpu.pc.reset();
  auto &p = cpu.pins;
  auto clock = [&] {
    uint32_t result[5]{};
    assert(runner_run(&cpu, 1, 0, 0, 0, result) && result[2] == 1);
  };
  p[P_avm_address] = 0x8000 / 4;
  p[P_avm_write] = 1;
  clock();
  assert(!p[P_rst_n] && cpu.pc.memory.word(0x8000) == 0);
  clock();
  assert(p[P_rst_n] && cpu.pc.memory.word(0x8000) == 0x55ff22ff);
  p[P_avm_write] = 0;

  // Neither the last physical word nor an all-ones reply is an idle sentinel.
  for (unsigned i = 0; i < 4; ++i) cpu.pc.memory.write(0xfffffffc + i, 0xff);
  p[P_avm_address] = 0xfffffffc / 4;
  p[P_avm_burstcount] = 1;
  p[P_avm_read] = 1;
  clock();
  assert(!p[P_avm_readdatavalid]);
  p[P_avm_read] = 0;
  clock();
  assert(p[P_avm_readdatavalid] && p[P_avm_readdata] == 0xffffffff);
  clock();
  assert(!p[P_avm_readdatavalid]);

  // A held output request gets a single reply. Changing its data without a
  // low strobe issues a new transaction and must not be lost.
  p[P_io_write_address] = 0x21;
  p[P_io_write_length] = 1;
  p[P_io_write_data] = 0x5f;
  p[P_io_write_do] = 1;
  clock();
  assert(!p[P_io_write_done]);
  clock();
  assert(p[P_io_write_done]);
  p[P_io_write_data] = 0xa8;
  clock();
  assert(!p[P_io_write_done]);
  clock();
  assert(p[P_io_write_done] && ao486_io_read(&cpu, 0x21, 1) == 0xa8);
}
