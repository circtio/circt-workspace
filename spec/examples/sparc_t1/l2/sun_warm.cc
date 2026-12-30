// Test-only memory backing for the PLI arguments of Sun's $l2_warm.
// Keep all data, tag, VUAD and ECC arithmetic in the upstream generator.
#include <cstdio>
#include <cstdlib>

#define _G_GLOBAL_H_
#define _LIST_H_
using KeyType = unsigned long long;
using b_tree_node_ptr = void*;
struct addr_record { KeyType addr; };
using addr_record_ptr = addr_record*;
template<class T> struct List { void append(T*) { std::abort(); } };
struct s_tfnodeinfo {
  int node_ngroups;
  struct { char* memoryval_p; } node_value;
};
static s_tfnodeinfo slots[304];
static void tf_nodeinfo(int position, s_tfnodeinfo* out) {
  int index = (position - 1) % 76;
  int groups = index < 12 ? 4 : index < 28 ? 14 : 20;
  int rows = groups == 14 ? 32 : 1024;
  *out = slots[position - 1] = {groups, {new char[rows * groups * 2]()}};
}
#define private public
#include "warm.inc"
#undef private

static l2warm cache;
int main() {
  cache.set();
  cache.replace = 1;
  for (int i = 0; i < 4; ++i) cache.l2_clear_vuad(i);
  int ways[4096] = {};
  KeyType pa;
  unsigned char data[64];
  while (std::scanf("%llx", &pa) == 1) {
    for (auto& byte : data) if (std::scanf("%2hhx", &byte) != 1) return 1;
    if ((pa >> 28) >= 0x200) continue; // tools/pli/iop/bw_lib.c
    int way = ways[(pa >> 6) & 4095]++;
    if (way >= 12) return 2;
    cache.round_robin[(pa >> 6) & 3] = way;
    if (!cache.slam(pa, reinterpret_cast<char*>(data))) return 3;
  }
  for (int i = 0; i < 304; ++i) {
    int bytes = slots[i].node_ngroups;
    int way = bytes == 4 ? i % 76 : (i % 76 - 28) % 12;
    for (int row = 0; row < (bytes == 14 ? 32 : 1024); ++row) {
      if (bytes != 14 && !cache.blackboard[i / 76][way][row]) continue;
      auto ptr = slots[i].node_value.memoryval_p + row * bytes * 2;
      std::printf("%d %d ", i, row);
      for (int j = bytes - 1; j >= 0; --j) std::printf("%02x", ptr[j] & 255);
      std::puts("");
    }
  }
}
