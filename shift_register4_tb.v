`timescale 1ns/1ps
module shift_register4_tb;
reg clk=0,rst=1,sl=0,sr=0;reg [1:0] mode=0;reg [3:0] p=0,e=0;wire [3:0] q;integer i;always #5 clk=~clk;shift_register4 dut(clk,rst,mode,sl,sr,p,q);
initial begin
@(posedge clk);#1;if(q!==0)$fatal(1,"reset");@(negedge clk);rst=0;
for(i=0;i<32;i=i+1)begin mode=i%4;sl=i[2];sr=i[3];p=i;
case(mode)1:e={sr,e[3:1]};2:e={e[2:0],sl};3:e=p;endcase
@(posedge clk);#1;if(q!==e)$fatal(1,"shift");@(negedge clk);end
    $display("PASS: shift_register4");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: shift_register4"); end
endmodule
