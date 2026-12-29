`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 02:23:18 AM
// Design Name: 
// Module Name: keypad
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
module keypad (Clk,Reset,columns,rows,key,enter);
    input Clk,Reset;
    input [3:0] columns;
    output reg [3:0] rows,key;
    output reg enter;
    reg [3:0] number,decoded_key;
    reg [2:0] state,next;
    parameter S0=3'd0,S1=3'd1,S2=3'd2,S3=3'd3,
              S4=3'd4,S5=3'd5,S6=3'd6,S7=3'd7;
    always @(*) begin
        next=state;
        case(state)
            S0: if(columns!=4'b1111) next=S1;
            S1: if(columns==4'b1111) next=S2; else next=S5;
            S2: if(columns==4'b1111) next=S3; else next=S5;
            S3: if(columns==4'b1111) next=S4; else next=S5;
            S4: if(columns==4'b1111) next=S0; else next=S5;
            S5: next=S6;
            S6: next=S7;
            S7: if(columns==4'b1111) next=S0;
            default: next=S0;
        endcase
    end
    always @(posedge Clk or posedge Reset)
    begin
        if (Reset)
            state <= S0;
        else
            state <= next;
    end

    // Row and column decoding
    always @(rows, columns)
    begin
        decoded_key = 4'd0;

        case (rows)

            // First row: 1, 2, 3, A
            4'b1110:
            begin
                case (columns)

                    4'b1110: decoded_key = 4'd1;
                    4'b1101: decoded_key = 4'd2;
                    4'b1011: decoded_key = 4'd3;
                    4'b0111: decoded_key = 4'd10;

                    default:
                        decoded_key = 4'd0;

                endcase
            end

            // Second row: 4, 5, 6, B
            4'b1101:
            begin
                case (columns)

                    4'b1110: decoded_key = 4'd4;
                    4'b1101: decoded_key = 4'd5;
                    4'b1011: decoded_key = 4'd6;
                    4'b0111: decoded_key = 4'd11;

                    default:
                        decoded_key = 4'd0;

                endcase
            end

            // Third row: 7, 8, 9, C
            4'b1011:
            begin
                case (columns)

                    4'b1110: decoded_key = 4'd7;
                    4'b1101: decoded_key = 4'd8;
                    4'b1011: decoded_key = 4'd9;
                    4'b0111: decoded_key = 4'd12;

                    default:
                        decoded_key = 4'd0;

                endcase
            end

            // Fourth row: *, 0, #, D
            4'b0111:
            begin
                case (columns)

                    4'b1110: decoded_key = 4'd15;
                    4'b1101: decoded_key = 4'd0;
                    4'b1011: decoded_key = 4'd14;
                    4'b0111: decoded_key = 4'd13;

                    default:
                        decoded_key = 4'd0;

                endcase
            end

            default:
                decoded_key = 4'd0;

        endcase
    end

    always @(posedge Clk or posedge Reset) begin
        if(Reset) begin
            rows<=4'b0000; key<=0; number<=0; enter<=0;
        end
        else begin
             enter<=0;
            case(state)
                S0: if(columns==4'b1111) rows<=4'b0000;
                    else rows<=4'b1110;
                S1: if(columns==4'b1111) rows<=4'b1101;
                    else number<=decoded_key;
                S2: if(columns==4'b1111) rows<=4'b1011;
                    else number<=decoded_key;
                S3: if(columns==4'b1111) rows<=4'b0111;
                    else number<=decoded_key;
                S4: if(columns==4'b1111) rows<=4'b0000;
                    else number<=decoded_key;
                S5: begin key<=number; rows<=4'b0000; end
                S6: enter<=1;  
                S7: rows<=4'b0000; 
            endcase
        end
    end
endmodule
