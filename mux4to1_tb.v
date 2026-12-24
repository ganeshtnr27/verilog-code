`timescale 1ns/1ps
module mux4to1_tb;
reg [3:0] d; reg [1:0] sel; wire y; integer i,j; mux4to1 dut(d,sel,y);
initial begin
for(i=0;i<16;i=i+1) for(j=0;j<4;j=j+1) begin d=i;sel=j;#1;if(y!==d[j]) $fatal(1,"Mux");end
    $display("PASS: mux4to1");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: mux4to1"); end
endmodule
