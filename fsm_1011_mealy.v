`timescale 1ns/1ps
module fsm_1011_mealy(input wire clk,rst,bit_in,output reg detected);
    reg [2:0] state,next_state;
    always @(posedge clk) if(rst) state<=0; else state<=next_state;
    
    always @* begin
        next_state=0;
        detected=0;
        case(state)
            0: begin next_state = bit_in ? 1 : 0; detected = bit_in ? 1'b0 : 1'b0; end
            1: begin next_state = bit_in ? 1 : 2; detected = bit_in ? 1'b0 : 1'b0; end
            2: begin next_state = bit_in ? 3 : 0; detected = bit_in ? 1'b0 : 1'b0; end
            3: begin next_state = bit_in ? 1 : 2; detected = bit_in ? 1'b1 : 1'b0; end
            default: next_state=0;
        endcase
    end
endmodule
