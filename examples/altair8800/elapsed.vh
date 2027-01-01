// SPDX-License-Identifier: MIT
// All receivers sample on clock enables. Fold the idle clocks *before*
// the last edge of the span, which can itself be a CPU or shift edge.
// The host separately bounds the span at external sample/command times.
wire [5:0] led_wait = -u_led.div;
wire [5:0] sw_wait = -u_sw.div;
wire [14:0] debounce_wait = 15'd27000 - tickdiv;

always @* begin
    elapsed = budget;
    if (5'd23 - cediv < elapsed)
        elapsed = 5'd23 - cediv;
    if (led_wait < {1'b0, elapsed})
        elapsed = led_wait[4:0] + 5'd1;
    if (sw_wait < {1'b0, elapsed})
        elapsed = sw_wait[4:0] + 5'd1;
    // Land on the debounce or baud counter's zero, then clock it alone.
    if (debounce_wait < {10'b0, elapsed})
        elapsed = debounce_wait[4:0];
    if (u_sio.u_tx.active && u_sio.u_tx.baud < {11'b0, elapsed})
        elapsed = u_sio.u_tx.baud[4:0];

    // The panel FSM can update without a clock enable following a command.
    // Keep both edges for these and for all non-idle receiver states.
    if (!btn_rst_n || |rst_sync || cpu_rst_r || |rst_cnt || turbo || cediv == 0 || tick1k ||
        |sw_pe || pc_ld || pnl_we || dep_pend || pend_sync || stop_req ||
        stepping || step_left || !uart_rxp || u_sio.u_rx.sync != 2'b11 ||
        u_sio.u_rx.active || u_sio.rx_valid || elapsed == 0)
        elapsed = 1;
end
