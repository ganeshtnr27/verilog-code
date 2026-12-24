`timescale 1ns/1ps
module mux10to1_encoded_tb;
reg [9:0] d;reg [1:0] lane,bank;wire y;integer i,j,k,index;
mux10to1_encoded dut(d,lane,bank,y);
initial begin
 for(i=0;i<1024;i=i+1)for(j=0;j<4;j=j+1)for(k=0;k<4;k=k+1)begin
   d=i;bank=j;lane=k;index=(j<2)?4*j+k:8+j-2;#1;
   if(y!==d[index])$fatal(1,"encoded mux");
 end
 $display("PASS: mux10to1_encoded");
 $finish;
end
endmodule
