`timescale 1ns/1ps
module encoder8to3_tb;
reg [7:0] d; wire [2:0] code; wire valid; integer i,j,e;
encoder8to3 dut(d,code,valid);
initial begin
for(i=0;i<256;i=i+1) begin
 d=i; e=0; for(j=0;j<8;j=j+1) if((i>>j)&1) e=j;
 #1; if(code !== e[2:0] || valid !== (i!=0)) $fatal(1,"Encoder");
end
    $display("PASS: encoder8to3");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: encoder8to3"); end
endmodule
