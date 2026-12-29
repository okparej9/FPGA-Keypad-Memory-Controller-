`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 02:55:51 AM
// Design Name: 
// Module Name: lab2_decoder_part2
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module lab2_decoder_part2 (A, X);
    input [3:0] A;
    output reg [1:7] X;

    // Active-low segments: a, b, c, d, e, f, g
    always @(*) begin
        case (A)
            4'd0:    X = 7'b0000001;
            4'd1:    X = 7'b1001111;
            4'd2:    X = 7'b0010010;
            4'd3:    X = 7'b0000110;
            4'd4:    X = 7'b1001100;
            4'd5:    X = 7'b0100100;
            4'd6:    X = 7'b0100000;
            4'd7:    X = 7'b0001111;
            4'd8:    X = 7'b0000000;
            4'd9:    X = 7'b0000100;
            4'd14:   X = 7'b1111111;  // Blank
            4'd15:   X = 7'b1111110;  // Minus
            default: X = 7'b1111111;
        endcase
    end
endmodule
