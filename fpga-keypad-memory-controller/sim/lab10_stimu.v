`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2026 08:54:44 AM
// Design Name: 
// Module Name: lab10_stimu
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
module part2_tb;

    reg Clk, Reset, E;
    reg [3:0] digit;

    wire Enable, ReadWrite;
    wire [2:0] Address;
    wire [16:0] DataIn;
    reg [16:0] DataOut;
     reg [16:0] Mem [0:7];

    // Instantiate part2

   part2 uut (
    .digit(digit),
    .Clk(Clk),
    .Reset(Reset),
    .E(E),
    .Enable(Enable),
    .ReadWrite(ReadWrite),
    .Address(Address),
    .DataIn(DataIn),
    .DataOut(DataOut)
);


    // Clock

    initial Clk = 0;
    always #50 Clk = ~Clk;


    // RAM memory

    always @(posedge Clk)
    begin
        if (Enable)
        begin
            if (ReadWrite)
                DataOut <= Mem[Address];
            else
                Mem[Address] <= DataIn;
        end
        else
            DataOut <= 17'bz;
    end


    // Reset, Enable and simulation

    initial begin

        Reset = 1;
        E = 0;
        digit = 0;#100;
        
        Reset = 0;#100;
        
        
        // Enter 2, D, 15, 15, D
        
         digit = 2;
        E = 1;#100;
        
         digit = 13;
        E = 1;#100;
        
          digit = 15;
        E = 1;#100;
        
          digit = 15;
        E = 1;#100;
        
          digit = 13;
          E = 1;#100;
        
          digit = 14;
        E = 1;#100;
        
        E = 0; #100;
        
        
        
        // Enter number 1234 
        digit = 1;
        E = 1;

        #100;
        E = 0;

        #100;
        digit = 2;
        E = 1;

        #100;
        E = 0;

        #100;
        digit = 3;
        E = 1;

        #100;
        E = 0;

        #100;
        digit = 4;
        E = 1;

        #100;
        E = 0;


        // D key: Store 1234 in RAM

        #100;
        digit = 13;
        E = 1;

        #100;
        E = 0;


        // Pound key: Clear display

        #100;
        digit = 14;
        E = 1;

        #100;
        E = 0;#100
       //// Input 3, 4 , 5 , 6, then Press A and then B afterwards. 
         Reset = 1;#100;
        
         Reset = 0;#100;
        
        
     // Enter and save 3
digit = 3;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 4
digit = 4;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 5
digit = 5;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 6
digit = 6;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Press A five times (Older numbers)
digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;


// Press B four times (Newer numbers)
digit = 11;
E = 1; #100;

digit = 11;
E = 1; #100;

digit = 11;
E = 1; #100;

digit = 11;
E = 1; #100;


// Clear display
digit = 14;
E = 1; #100;

E = 0;

      ////////////enter 12 different digit btw 0 - 9, and save each of every one of them. 
      ////////////Then press A, the oldest digit should be the 5 entered digit 
       
         Reset = 1;#100;
        
         Reset = 0;#100;
         
        // Enter and save 2
digit = 2;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 4
digit = 4;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 7
digit = 7;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 9
digit = 9;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 6
digit = 6;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 5
digit = 5;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 4
digit = 4;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 3
digit = 3;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 1

digit = 1;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 6

digit = 6;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 5

digit = 5;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Enter and save 3

digit = 3;
E = 1; #100;

digit = 13;
E = 1; #100;

digit = 14;
E = 1; #100;


// Press A ten times


digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;

digit = 10;
E = 1; #100;


// Press B three times

digit = 11;
E = 1; #100;

digit = 11;
E = 1; #100;

digit = 11;
E = 1; #100;


// C key: Return to original number 

        #100;
        digit = 12;
        E = 1;

        #100;
        E = 0;

        // Pound key: Clear display

        #100;
        digit = 14;
        E = 1;

        #100;
        E = 0;

        #200;
       
    end

endmodule
 