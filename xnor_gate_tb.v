`timescale 1ns/1ps
module xnor_gate_tb;
reg a; reg b; wire y; integer i;
xnor_gate dut(a,b,y);
initial begin
for(i=0;i<4;i=i+1) begin {a,b}=i; #1; if (y !== (i==0 || i==3)) $fatal(1,"Mismatch"); end
    $display("PASS: xnor_gate");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: xnor_gate"); end
endmodule
