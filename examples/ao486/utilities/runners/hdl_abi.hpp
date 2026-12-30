// The generated preamble defines the AO486 port indices, names, and the
// backend-specific model. Both models use the same host bus timing.
static int signal_index(const char *name) {
  if (!name) return -1;
  for (unsigned i = 0; i < SIGNAL_COUNT; ++i)
    if (std::strcmp(name, signal_names[i]) == 0) return static_cast<int>(i);
  return -1;
}

// History is copied on demand. Each row contains native-endian 64-bit
// integers, without C++ container or struct layout leaking into Ruby.
template<class Rows>
static size_t history_bytes(const Rows &rows, char *out, size_t capacity) {
  const size_t stride = sizeof(typename Rows::value_type);
  if (!out) return rows.size() * stride;
  size_t used = 0;
  for (const auto &row : rows) {
    if (capacity - used < stride) break;
    std::memcpy(out + used, row.data(), stride);
    used += stride;
  }
  return used;
}

static size_t pc_blob(const ao486::Pc &pc, unsigned op, char *out, size_t capacity) {
  const auto &io = pc.io;
  const auto &d = io.disks;
  const auto &t = io.clock;
  const auto copy = [&](const void *src, size_t len) {
    if (!out) return len;
    const size_t size = std::min(len, capacity);
    if (size) std::memcpy(out, src, size);
    return size;
  };
  switch (op) {
    case 7: return history_bytes(pc.history, out, capacity);
    case 8: return history_bytes(d.history, out, capacity);
    case 9: return copy(io.serial.data(), io.serial.size());
    case 10: {
      const uint16_t words[] = {d.ax, d.bx, d.cx, d.dx, d.es, d.result_ax, d.result_bx,
                                d.result_cx, d.result_dx, d.flags};
      return copy(words, sizeof(words));
    }
    case 11: {
      const uint16_t words[] = {t.ax, t.cx, t.dx, t.result_ax, t.result_cx, t.result_dx, 0};
      return copy(words, sizeof(words));
    }
    default: return 0;
  }
}

extern "C" {
void *sim_create(const char *, size_t, unsigned, char **error) {
  if (error) *error = nullptr;
  auto *model = new Model();
  model->reset();
  model->pc.reset();
  return model;
}

void sim_destroy(Model *model) { delete model; }
void sim_free_error(char *error) { std::free(error); }

int sim_get_caps(Model *model, unsigned *flags) {
  if (!model || !flags) return 0;
  *flags = (1u << 0) | (1u << 6);  // indexed signals and runner
  return 1;
}

int sim_signal(Model *model, unsigned op, const char *name, unsigned idx,
               unsigned long value, unsigned long *out) {
  if (!model || !out) return 0;
  *out = 0;
  if (op < 4) idx = static_cast<unsigned>(signal_index(name));
  if (op == 0) { *out = idx < SIGNAL_COUNT; return 1; }
  if (idx >= SIGNAL_COUNT) return 0;
  switch (op) {
    case 1: *out = idx; return 1;
    case 2: case 4: *out = model->read(idx); return 1;
    case 3: case 5: return model->write(idx, value);
    default: return 0;
  }
}

int sim_exec(Model *model, unsigned op, unsigned long n, unsigned long,
             unsigned long *out, char **) {
  if (!model || !out) return 0;
  *out = 0;
  switch (op) {
    case 0: model->eval(); return 1;
    case 1: case 2: model->eval(); return 1;
    case 5: model->reset(); model->pc.reset(); return 1;
    case 6:
      for (unsigned long i = 0; i < n; ++i) {
        model->write(P_clk, 0); model->eval();
        model->write(P_clk, 1); model->eval();
      }
      *out = n;
      return 1;
    case 7: *out = SIGNAL_COUNT; return 1;
    default: return 0;
  }
}

// TraceSupport in the shared Ruby runtime captures the named ports.
int sim_trace(Model *, unsigned, const char *, unsigned long *) { return 0; }

size_t sim_blob(Model *model, unsigned op, char *buffer, size_t capacity) {
  if (!model) return 0;
  if (op > 1) return pc_blob(model->pc, op, buffer, capacity);
  const char *names = op == 0 ? input_names : output_names;
  const size_t size = std::strlen(names);
  if (!buffer) return size;
  const size_t count = size < capacity ? size : capacity;
  std::memcpy(buffer, names, count);
  return count;
}

int runner_get_caps(Model *model, unsigned *caps) {
  if (!model || !caps) return 0;
  caps[0] = 7; // AO486
#ifdef __EMSCRIPTEN__
  // The worker maps RAM directly. The module does not export runner_mem.
  caps[1] = 0;
#else
  caps[1] = (1u << 0) | (1u << 1) | (1u << 7); // main, ROM and disk
#endif
  caps[2] = 0;
  caps[3] = 3 | (0xfffu << 18);
  return 1;
}

uint64_t runner_probe(Model *model, unsigned op, unsigned) {
  if (!model) return 0;
  const auto &pc = model->pc;
  const auto &io = pc.io;
  const auto &d = io.disks;
  const auto state = [](uint64_t ax, uint64_t result, uint64_t flags) {
    return ax | (result << 16) | (flags << 32);
  };
  switch (op) {
    case 0: return 7;
    case 1: return 1;
    case 18: return (pc.last_read.port << 8) | pc.last_read.length;
    case 19: return (pc.last_write.port << 8) | pc.last_write.length;
    case 20: return pc.last_write.data;
    case 21: return pc.last_irq < 0 ? 0 : pc.last_irq;
    case 22: return state(d.ax, d.result_ax, d.flags);
    case 23: return state(io.video.ax, io.video.result_ax, 0);
    case 24: return state(io.keyboard.ax, io.keyboard.result_ax, io.keyboard.flags);
    case 25: return state(io.clock.ax, io.clock.result_ax, 0);
    case 26: return d.bx;
    case 27: return d.cx;
    case 28: return d.dx;
    case 29: return d.es;
    default: return 0;
  }
}

// Same five-word result layout used by the other native CPU runners.
int runner_run(Model *model, uint32_t cycles, uint8_t key, int ready, unsigned, uint32_t *out) {
  if (!model || !out) return 0;
  auto &pc = model->pc;
  out[1] = ready && pc.io.enqueue(key);
  pc.run(*model, cycles);
  out[0] = pc.io.video.dirty;
  out[2] = cycles;
  out[3] = out[4] = 0;
  return 1;
}

// The standard runner_run accepts one key. Consume at most one input byte
// per clock for pasted text, without retaining a pointer into the caller.
int ao486_run_keys(Model *model, uint32_t cycles, const uint8_t *keys, uint32_t size) {
  if (!model || !keys || size > cycles) return -1;
  model->pc.run(*model, cycles, keys, size);
  return model->pc.io.video.dirty;
}

size_t runner_mem(Model *model, unsigned op, unsigned space, size_t offset, uint8_t *data,
                  size_t length, unsigned flags) {
  if (!model || !data || op > 2 || offset > UINT32_MAX || length > UINT32_MAX ||
      uint64_t(offset) + length > (uint64_t(1) << 32)) return 0;
  auto &pc = model->pc;
  if (space == 7) {
    // Flags select A, B or HDD. Replacement discards trailing bytes
    // when swapping a shorter disk into the active drive.
    auto &d = pc.io.disks;
    auto &store = flags & 2 ? d.hdd : d.floppy[flags & 1];
    if (op == 1) {
      const size_t count = offset < store.size() ? std::min(length, store.size() - offset) : 0;
      if (count) std::memcpy(data, store.data() + offset, count);
      std::memset(data + count, 0, length - count);
    } else {
      if (offset > SIZE_MAX - length || length + offset > store.max_size()) return 0;
      if (flags & 4) store.clear();
      if (store.size() < offset + length) store.resize(offset + length);
      if (length) std::memcpy(store.data() + offset, data, length);
    }
    return length;
  }
  if (space > 1) return 0;
  auto &mem = pc.memory;
  for (size_t i = 0; i < length; ++i) {
    const uint32_t address = offset + i;
    if (op == 1)
      data[i] = space == 1 ? mem.rom(address) : flags & 1 ? mem.read(address) : mem.raw(address);
    else if (space == 1)
      mem.load_rom(address, data[i]);
    else if (!(flags & 1) || !mem.is_rom(address))
      mem.write(address, data[i]);
  }
  return length;
}

void ao486_geometry(Model *model, unsigned drive, const uint32_t *values) {
  if (!model || drive > 2 || !values) return;
  auto &io = model->pc.io;
  io.disks.geometry[drive] = {values[0], values[1], values[2], values[3], values[4], values[5]};
  if (drive < 2) {
    const unsigned shift = drive ? 0 : 4;
    io.cmos[0x10] = (io.cmos[0x10] & ~(15u << shift)) | ((values[4] & 15) << shift);
  }
}

uint32_t ao486_io_read(Model *model, unsigned port, unsigned length) {
  return model ? model->pc.io.read(port, length) : 0;
}

void ao486_io_write(Model *model, unsigned port, unsigned length, uint32_t data) {
  if (model) model->pc.io.write(port, length, data);
}
}
