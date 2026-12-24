`timescale 1ns/1ps
module sr_latch(input wire en, rst, s, r, output reg q, output wire invalid);
    assign invalid = s & r;
    
    always @* begin
        if(rst) q <= 0;
        else if(en) case({s,r}) 2'b01:q<=0; 2'b10:q<=1; default: ; endcase
    end
endmodule
