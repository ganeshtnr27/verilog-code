`timescale 1ns/1ps
module counter4_tb;
reg clk=0,rst=1,en=0,up=1;wire [3:0] q;reg [3:0] e=0;integer i;always #5 clk=~clk;counter4 dut(clk,rst,en,up,q);
initial begin
@(posedge clk);#1;if(q!==0)$fatal(1,"reset");@(negedge clk);rst=0;
for(i=0;i<40;i=i+1)begin en=(i!=18);up=(i<20);if(en)e=up?e+1:e-1;@(posedge clk);#1;if(q!==e)$fatal(1,"counter");@(negedge clk);end
    $display("PASS: counter4");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: counter4"); end
endmodule
