`timescale 1ns/1ps
module mux10to1_tb;
reg [9:0] d; reg [3:0] sel; wire y; integer i,j; reg e; mux10to1 dut(d,sel,y);
initial begin
for(i=0;i<1024;i=i+1) for(j=0;j<16;j=j+1) begin d=i;sel=j; e=0; if(j<10) e=d[j]; #1;if(y!==e) $fatal(1,"Mux");end
    $display("PASS: mux10to1");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: mux10to1"); end
endmodule
