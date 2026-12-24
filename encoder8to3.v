`timescale 1ns/1ps
module encoder8to3(input wire [7:0] d, output reg [2:0] code, output wire valid);
    integer i;
    assign valid = |d;
    // Highest asserted input wins; all zero -> code=0, valid=0.
    always @* begin
        code = 0;
        for (i=0; i<8; i=i+1) if(d[i]) code=i;
    end
endmodule
