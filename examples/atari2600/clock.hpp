// SPDX-License-Identifier: MIT
// Edge scheduler for tiny-atari-2600 and Verilator 5.048.
#pragma once
#include "VSystem___024root.h"

void VSystem___024root___nba_sequent__TOP__0(VSystem___024root*);
void VSystem___024root___nba_sequent__TOP__1(VSystem___024root*);
void VSystem___024root___nba_sequent__TOP__2(VSystem___024root*);
void VSystem___024root___nba_sequent__TOP__3(VSystem___024root*);
void VSystem___024root___nba_comb__TOP__0(VSystem___024root*);

namespace atari_clock {
using Core = VSystem___024root;

// Three of four edges have no 6502 bus transaction. Let Clang specialize
// Verilator's original first register group under these checked conditions.
// Every clock still includes TIA audio, collision and horizontal timing.
static VL_ATTR_NOINLINE bool idle(Core* d) {
    if (d->atari2600__DOT__cpu_enable || d->reset || !d->system_enable ||
        d->atari2600__DOT____Vcellinp__cpu__RDY || d->atari2600__DOT____Vcellinp__tia__stb_i ||
        d->atari2600__DOT__tia__DOT__valid_write_cmd ||
        d->atari2600__DOT__pia__DOT__valid_cmd || d->atari2600__DOT__pia__DOT__valid_write_cmd)
        return false;
#if __has_cpp_attribute(clang::always_inline)
    [[clang::always_inline]]
#endif
    VSystem___024root___nba_sequent__TOP__0(d);
    return true;
}

static VL_ATTR_NOINLINE void rising(Core* d) {
    const bool enabled = d->atari2600__DOT__cpu_enable;
    const auto flags = d->atari2600__DOT__cpu__DOT__P;
    const bool stalled = d->atari2600__DOT__stall_cpu;
    // This is the posedge path of the verified eval_nba, with all four
    // register groups in order. Reset and its release use ordinary eval().
    if (!idle(d)) VSystem___024root___nba_sequent__TOP__0(d);
    VSystem___024root___nba_sequent__TOP__1(d);
    VSystem___024root___nba_sequent__TOP__2(d);
    VSystem___024root___nba_sequent__TOP__3(d);
    // The CPU/bus combinational cone sees held data and address while
    // RDY and cpu_enable remain low. Flag registers still update, and
    // WSYNC can release the CPU. Re-evaluate on either kind of change.
    if (enabled || d->atari2600__DOT__cpu_enable || flags != d->atari2600__DOT__cpu__DOT__P ||
        stalled != d->atari2600__DOT__stall_cpu)
        VSystem___024root___nba_comb__TOP__0(d);
}
}  // namespace atari_clock
