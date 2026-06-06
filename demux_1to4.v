`include "demux_1to2.v"

module demux_1to4(
    input        i,
    input  [1:0] sel,
    output [3:0] y
);

wire w0, w1;

// First stage
demux_1to2 d1 (
    .i(i),
    .sel(sel[1]),
    .y0(w0),
    .y1(w1)
);

// Second stage
demux_1to2 d2 (
    .i(w0),
    .sel(sel[0]),
    .y0(y[0]),
    .y1(y[1])
);

demux_1to2 d3 (
    .i(w1),
    .sel(sel[0]),
    .y0(y[2]),
    .y1(y[3])
);

endmodule
