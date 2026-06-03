
`timescale 1ns / 1ps

module alu_tb;

    reg [3:0] a;
    reg [3:0] b;
    reg [2:0] opcode;

    wire carry;
    wire [3:0] op;

    alu uut (
        .a(a), 
        .b(b), 
        .opcode(opcode), 
        .carry(carry), 
        .op(op)
    );

    initial begin
        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);
        
        $monitor("Time=%0t | Opcode=%b | a=%d (%b) b=%d (%b) | op=%d (%b) carry=%b", 
                 $time, opcode, a, a, b, b, op, op, carry);

        $display("ALU  TESTBENCH ");
        
        
        // TEST CASE 1: ADD
        $display("\n Testing ADD ");
        a = 4'd5;  b = 4'd3;  opcode = 3'b000; #10;
        a = 4'd12; b = 4'd5;  opcode = 3'b000; #10;
        a = 4'd15; b = 4'd15; opcode = 3'b000; #10; 

        // TEST CASE 2: SUB        
        $display("\n--- Testing SUB ---");
        a = 4'd10; b = 4'd4;  opcode = 3'b001; #10; 
        a = 4'd5;  b = 4'd5;  opcode = 3'b001; #10; 
        a = 4'd3;  b = 4'd7;  opcode = 3'b001; #10; 

        
        // TEST CASE 3: BITWISE AND 
        
        $display("\n Testing AND ");
        a = 4'b1011; b = 4'b1100; opcode = 3'b010; #10; 
        a = 4'b0000; b = 4'b1111; opcode = 3'b010; #10; 

        // TEST CASE 4: BITWISE OR (Opcode 011)
        $display("\n Testing OR ");
        a = 4'b1010; b = 4'b0101; opcode = 3'b011; #10; 
        a = 4'b0000; b = 4'b0000; opcode = 3'b011; #10; 

        // TEST CASE 5: BITWISE XOR (Opcode 100)
        $display("\n--- Testing XOR ---");
        a = 4'b1100; b = 4'b1010; opcode = 3'b100; #10; 
        a = 4'b1111; b = 4'b1111; opcode = 3'b100; #10; 

        // TEST CASE 6: BITWISE NOT 
        $display("\n TESTING NOT");
        a = 4'b1010; b = 4'b1111; opcode = 3'b101; #10;
        a = 4'b0000; b = 4'b0000; opcode = 3'b101; #10; 

        // TEST CASE 7: SHIFT LEFT (Opcode 110)
        $display("\n Testing SHL ");
        a = 4'b0011; b = 4'd1;  opcode = 3'b110; #10; 
        a = 4'b1001; b = 4'd1;  opcode = 3'b110; #10; 
        a = 4'b0011; b = 4'd2;  opcode = 3'b110; #10; 

        // TEST CASE 8: SHIFT RIGHT (Opcode 111)
        $display("\n Testing SHR ");
        a = 4'b1100; b = 4'd1;  opcode = 3'b111; #10; 
        a = 4'b1111; b = 4'd2;  opcode = 3'b111; #10;
        // TEST CASE 9: DEFAULT / INVALID OPCODE
        $display("\n Testing Default Case ");
        a = 4'd5; b = 4'd5; opcode = 3'b111; 
        #10;
        opcode = 3'b101;
        
        $display("\n COMPLETE ");
        $finish;
    end
      
endmodule
