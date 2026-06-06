`include "demux_1to4.v"

module tb;

reg i;
reg [1:0]sel;
wire [3:0]y;

demux_1to4 dut(i, sel, y);

initial begin
    $display("Simulation Start");

    $monitor("time=%0t i=%b sel=%b y=%b",
              $time, i, sel, y);

    repeat(10) begin
        {i,sel} = $random;
        #10;
    end

   
end

endmodule

