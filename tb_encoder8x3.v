
`timescale 1ns/1ps

module tb_encoder8x3;

reg [7:0] i;
wire [2:0] x;

// Instantiate the DUT
encoder8x3 uut (
    .i(i),
    .x(x)
);

initial
begin
    $monitor("Time = %0t | Input i = %b | Output x = %b", $time, i, x);

    i = 8'b00000001; #10;
    i = 8'b00000010; #10;
    i = 8'b00000100; #10;
    i = 8'b00001000; #10;
    i = 8'b00010000; #10;
    i = 8'b00100000; #10;
    i = 8'b01000000; #10;
    i = 8'b10000000; #10;

    $finish;
end

endmodule
