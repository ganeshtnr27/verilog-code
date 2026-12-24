`timescale 1ns/1ps
module fsm_1011_moore(input wire clk,rst,bit_in,output wire detected);
    reg [2:0] state,next_state;
    always @(posedge clk) if(rst) state<=0; else state<=next_state;
    assign detected = (state == 4);
    always @* begin
        next_state=0;
        
        case(state)
            0: begin next_state = bit_in ? 1 : 0; end
            1: begin next_state = bit_in ? 1 : 2; end
            2: begin next_state = bit_in ? 3 : 0; end
            3: begin next_state = bit_in ? 4 : 2; end
            4: begin next_state = bit_in ? 1 : 2; end
            default: next_state=0;
        endcase
    end
endmodule
