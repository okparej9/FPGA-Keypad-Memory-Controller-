`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 02:21:46 AM
// Design Name: 
// Module Name: updated part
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
module part2 (
    digit, Clk, Reset, E,
    Z4, Z3, Z2, Z1, Z0, present_state, sign,
    Enable, ReadWrite, Address, DataIn, DataOut
);

    input Clk, Reset, E;
    input [3:0] digit;
    input [16:0] DataOut;

    output reg [3:0] Z4, Z3, Z2, Z1, Z0;
    output [2:0] present_state;
    output reg sign;
    output reg Enable, ReadWrite;
    output reg [2:0] Address;
    output [16:0] DataIn;

    reg [3:0] A3, A2, A1, A0;
    reg [2:0] NextLocation, RamLocation;
    reg [3:0] Count;
    reg [2:0] state, next;
    reg [16:0] LastSaved;

    wire [2:0] Newest, Oldest;

    parameter S0 = 3'd0,
              S1 = 3'd1,
              S2 = 3'd2,
              S3 = 3'd3,
              S4 = 3'd4,
              S5 = 3'd5;

    parameter BLANK = 4'd14,
              MINUS = 4'd15;

    assign present_state = state;
    assign DataIn = {sign, A3, A2, A1, A0};
    assign Newest = NextLocation - 1'b1;
    assign Oldest = NextLocation - Count[2:0];


    // STATE REGISTER

    always @(posedge Clk or posedge Reset)
    begin
        if (Reset)
            state <= S0;
        else if (E)
            state <= next;
    end


    // NEXT STATE AND MEMORY CONTROL

    always @(*)
    begin
        next = state;
        Enable = 0;
        ReadWrite = 0;
        Address = 0;

        if (state == S5)
        begin
            Enable = 1;
            ReadWrite = 1;
            Address = RamLocation;
        end

        if (Reset)
        begin
            Enable = 0;
            ReadWrite = 0;
            Address = 0;
        end

        else if (E)
        begin
            case (state)

                S0:
                begin
                    if (digit == 0)
                        next = S0;

                    else if (digit <= 9)
                        next = S1;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                        begin
                            Enable = 1;
                            ReadWrite = 1;
                            Address = Newest;
                            next = S5;
                        end
                      end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end
                       end
                      end


                S1:
                begin
                    if (digit <= 9)
                        next = S2;

                    else if (digit == 14)
                        next = S0;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                        begin
                            Enable = 1;
                            ReadWrite = 1;
                            Address = Newest;
                            next = S5;
                        end
                      end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end
                       end
                      end


                S2:
                begin
                    if (digit <= 9)
                        next = S3;

                    else if (digit == 14)
                        next = S0;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                        begin
                            Enable = 1;
                            ReadWrite = 1;
                            Address = Newest;
                            next = S5;
                     end
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end
                       end
                       end


                S3:
                begin
                    if (digit <= 9)
                        next = S4;

                    else if (digit == 14)
                        next = S0;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                        begin
                            Enable = 1;
                            ReadWrite = 1;
                            Address = Newest;
                            next = S5;
                        end
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end
                       end
                       end


                S4:
                begin
                    if (digit == 14)
                        next = S0;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                        begin
                            Enable = 1;
                            ReadWrite = 1;
                            Address = Newest;
                            next = S5;
                        end
                      end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            Enable = 1;
                            ReadWrite = 0;
                            Address = NextLocation;
                        end
                       end
                      end


                S5:
                begin
                    if (digit == 11)
                    begin
                        if (RamLocation != Newest)
                            Address = RamLocation + 1'b1;
                    end

                    else if (digit == 14)
                        next = S0;

                    else if (digit == 10)
                    begin
                        if (RamLocation != Oldest)
                            Address = RamLocation - 1'b1;
                    end

                    else if (digit == 12)
                    begin
                        if (A3 != 0)
                            next = S4;

                        else if (A2 != 0)
                            next = S3;

                        else if (A1 != 0)
                            next = S2;

                        else if (A0 != 0)
                            next = S1;

                        else
                            next = S0;
                    end
                    end

                default:
                    next = S0;

            endcase
          end
        end


    // REGISTER TRANSFERS

    always @(posedge Clk or posedge Reset)
    begin
        if (Reset)
        begin
            A3 <= 0;
            A2 <= 0;
            A1 <= 0;
            A0 <= 0;
            sign <= 0;
            RamLocation <= 0;
            NextLocation <= 0;
            Count <= 0;
            LastSaved <= 0;
        end

        else if (E)
        begin
            case (state)

                S0:
                begin
                    if (digit == 0)
                        A0 <= 0;

                    else if (digit <= 9)
                        A0 <= digit;

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                            RamLocation <= Newest;
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;
                            Count <= Count + 1'b1;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;

                            if (Count < 8)
                                Count <= Count + 1'b1;
                        end
                       end
                      end


                S1:
                begin
                    if (digit <= 9)
                    begin
                        A1 <= A0;
                        A0 <= digit;
                    end

                    else if (digit == 15)
                        sign <= ~sign;

                    else if (digit == 14)
                    begin
                        A3 <= 0;
                        A2 <= 0;
                        A1 <= 0;
                        A0 <= 0;
                        sign <= 0;
                    end

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                            RamLocation <= Newest;
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;
                            Count <= Count + 1'b1;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;

                            if (Count < 8)
                                Count <= Count + 1'b1;
                        end
                       end
                       end


                S2:
                begin
                    if (digit <= 9)
                    begin
                        A2 <= A1;
                        A1 <= A0;
                        A0 <= digit;
                    end

                    else if (digit == 15)
                        sign <= ~sign;

                    else if (digit == 14)
                    begin
                        A3 <= 0;
                        A2 <= 0;
                        A1 <= 0;
                        A0 <= 0;
                        sign <= 0;
                    end

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                            RamLocation <= Newest;
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;
                            Count <= Count + 1'b1;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;

                            if (Count < 8)
                                Count <= Count + 1'b1;
                        end
                        end
                       end


                S3:
                begin
                    if (digit <= 9)
                    begin
                        A3 <= A2;
                        A2 <= A1;
                        A1 <= A0;
                        A0 <= digit;
                    end

                    else if (digit == 15)
                        sign <= ~sign;

                    else if (digit == 14)
                    begin
                        A3 <= 0;
                        A2 <= 0;
                        A1 <= 0;
                        A0 <= 0;
                        sign <= 0;
                    end

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                            RamLocation <= Newest;
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;
                            Count <= Count + 1'b1;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;

                            if (Count < 8)
                                Count <= Count + 1'b1;
                         end
                         end
                        end


                S4:
                begin
                    if (digit == 15)
                        sign <= ~sign;

                    else if (digit == 14)
                    begin
                        A3 <= 0;
                        A2 <= 0;
                        A1 <= 0;
                        A0 <= 0;
                        sign <= 0;
                    end

                    else if (digit == 10)
                    begin
                        if (Count != 0)
                            RamLocation <= Newest;
                    end

                    else if (digit == 13)
                    begin
                        if (Count == 0)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;
                            Count <= Count + 1'b1;
                        end

                        else if (DataIn != LastSaved)
                        begin
                            LastSaved <= DataIn;
                            NextLocation <= NextLocation + 1'b1;

                            if (Count < 8)
                                Count <= Count + 1'b1;
                        end
                    end
                end


                S5:
                begin
                    if (digit == 11)
                    begin
                        if (RamLocation != Newest)
                            RamLocation <= Address;
                    end

                    else if (digit == 14)
                    begin
                        A3 <= 0;
                        A2 <= 0;
                        A1 <= 0;
                        A0 <= 0;
                        sign <= 0;
                    end

                    else if (digit == 10)
                    begin
                        if (RamLocation != Oldest)
                            RamLocation <= Address;
                    end
                end

            endcase
        end
    end


    // DISPLAY OUTPUT LOGIC

    always @(*)
    begin
        Z4 = BLANK;

        case (state)

            S5:
            begin
                Z3 = DataOut[15:12];
                Z2 = DataOut[11:8];
                Z1 = DataOut[7:4];
                Z0 = DataOut[3:0];
            end

            default:
            begin
                Z3 = A3;
                Z2 = A2;
                Z1 = A1;
                Z0 = A0;
            end

        endcase


        if (Z3 != 0)
        begin
            if ((state == S5) ? DataOut[16] : sign)
                Z4 = MINUS;
        end

        else if (Z2 != 0)
        begin
            Z3 = BLANK;

            if ((state == S5) ? DataOut[16] : sign)
                Z3 = MINUS;
        end

        else if (Z1 != 0)
        begin
            Z3 = BLANK;
            Z2 = BLANK;

            if ((state == S5) ? DataOut[16] : sign)
                Z2 = MINUS;
        end

        else
        begin
            Z3 = BLANK;
            Z2 = BLANK;
            Z1 = BLANK;

            if (Z0 != 0)
            begin
                if ((state == S5) ? DataOut[16] : sign)
                    Z1 = MINUS;
            end
        end
    end

endmodule