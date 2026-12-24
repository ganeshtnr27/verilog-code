`timescale 1ns/1ps
module xor_gate_tb;
reg a; reg b; wire y; integer i;
xor_gate dut(a,b,y);
initial begin
for(i=0;i<4;i=i+1) begin {a,b}=i; #1; if (y !== (i==1 || i==2)) $fatal(1,"Mismatch"); end
    $display("PASS: xor_gate");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: xor_gate"); end
endmodule
