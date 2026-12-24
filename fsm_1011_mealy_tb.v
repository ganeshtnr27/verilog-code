`timescale 1ns/1ps
module fsm_1011_mealy_tb;
reg clk=0,rst=1,bit_in=0; wire detected;reg [3:0] hist=0;reg e;integer i,j;always #5 clk=~clk; fsm_1011_mealy dut(clk,rst,bit_in,detected);
initial begin
// All 8-bit streams, independently reset; compare a sliding-window oracle.
for(i=0;i<256;i=i+1)begin
 @(negedge clk); rst=1; hist=0; @(posedge clk); #1; @(negedge clk); rst=0;
 for(j=7;j>=0;j=j-1)begin
  bit_in=(i>>j)&1; hist={hist[2:0],bit_in}; e=(j<=4 && hist==4'b1011);
  #1;if(detected!==e)$fatal(1,"Mealy output"); @(posedge clk);#1;
  @(negedge clk);
 end
end
    $display("PASS: fsm_1011_mealy");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: fsm_1011_mealy"); end
endmodule
