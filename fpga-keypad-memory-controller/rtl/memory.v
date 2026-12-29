`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 02:45:45 AM
// Design Name: 
// Module Name: memory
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
module Memory_8_17 (Clock, Enable, ReadWrite, Address, DataIn, DataOut);
    input Clock, Enable, ReadWrite;
    input [2:0] Address;
    input [16:0] DataIn;
    output reg [16:0] DataOut;

    reg [16:0] Mem [0:7];

    always @(posedge Clock) begin
        if (Enable) begin
            if (ReadWrite) begin
                DataOut <= Mem[Address]; // READ
            end
            else begin
                Mem[Address] <= DataIn;  // WRITE
            end
        end
        else begin
            DataOut <= 17'bz; // Original lab behavior when disabled
        end
    end
endmodule
