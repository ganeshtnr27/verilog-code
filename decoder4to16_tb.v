`timescale 1ns/1ps
module decoder4to16_tb;
reg [3:0] code; wire [15:0] y; integer i; decoder4to16 dut(code,y);
initial begin
for(i=0;i<16;i=i+1) begin code=i; #1; if(y !== (16'h1 << i)) $fatal(1,"Decoder"); end
    $display("PASS: decoder4to16");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: decoder4to16"); end
endmodule
