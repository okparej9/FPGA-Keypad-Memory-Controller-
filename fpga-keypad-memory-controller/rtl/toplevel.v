`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 02:49:19 AM
// Design Name: 
// Module Name: toplevel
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


module toplevel ( ck, Reset, columns, rows, seg, an );
input ck, Reset;
input [3:0] columns;

output [3:0] rows;
output [0:7] seg;
output [7:0] an;

wire Clk, enter;
wire [3:0] digit;
wire ResetPart2;

wire [3:0] Z4, Z3, Z2, Z1, Z0;
wire [2:0] present_state;
wire sign;

wire Enable, ReadWrite;
wire [2:0] Address;
wire [16:0] DataIn, DataOut;

wire [1:7] digit4, digit3, digit2,
           digit1, digit0;

parameter Blank = 7'b1111111;

// Reset when # is pressed
assign ResetPart2 = Reset |
                   ((digit == 4'd15) && enter);

// Clock divider
clock_divider #(
    .n(1000),
    .logn(10)
) CD1 (
    .Clock(ck),
    .Reset(Reset),
    .clock_out(Clk)
);

// Keypad
keypad K1 (
    .Clk(Clk),
    .Reset(Reset),
    .columns(columns),
    .rows(rows),
    .key(digit),
    .enter(enter)
);

// Project 2 calculator and memory controller
part2 P1 ( .digit(digit), 
           .Clk(enter), 
           .Reset(Reset), 
           .E(1'b1), 
           .Z4(Z4),
            .Z3(Z3), 
            .Z2(Z2),
             .Z1(Z1),
              .Z0(Z0),
               .present_state(present_state), 
               .sign(sign),
                .Enable(Enable),
                 .ReadWrite(ReadWrite),
                  .Address(Address), 
                  .DataIn(DataIn), 
                  .DataOut(DataOut) );
                  
                  
// 8 x 17-bit RAM
Memory_8_17 M1 (
    .Clock(enter),
    .Enable(Enable),
    .ReadWrite(ReadWrite),
    .Address(Address),
    .DataIn(DataIn),
    .DataOut(DataOut)
);

// Seven-segment decoders
lab2_decoder_part2 decoder0 (
    .A(Z0),
    .X(digit0)
);

lab2_decoder_part2 decoder1 (
    .A(Z1),
    .X(digit1)
);

lab2_decoder_part2 decoder2 (
    .A(Z2),
    .X(digit2)
);

lab2_decoder_part2 decoder3 (
    .A(Z3),
    .X(digit3)
);

lab2_decoder_part2 decoder4 (
    .A(Z4),
    .X(digit4)
);

// Eight-digit seven-segment display
sSegDisplay_8 display_driver (
    .ck(ck),
    .digit0(digit0),
    .digit1(digit1),
    .digit2(digit2),
    .digit3(digit3),
    .digit4(digit4),
    .digit5(Blank),
    .digit6(Blank),
    .digit7(Blank),
    .seg(seg),
    .an(an)
);
endmodule


