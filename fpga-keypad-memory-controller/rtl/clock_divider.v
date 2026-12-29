`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 03:00:10 AM
// Design Name: 
// Module Name: clock_divider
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
module clock_divider (Clock,Reset,clock_out);
    input Clock,Reset;
    output reg clock_out;
    reg [logn-1:0] count;
    parameter n=1000,logn=10;
    always @(posedge Clock or posedge Reset) begin
        if(Reset) begin count<=0; clock_out<=0; end
        else if(count==n/2-1) begin count<=0; clock_out<=~clock_out; end
        else count<=count+1'b1;
    end
endmodule
