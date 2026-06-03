
module alu(
input [3:0]a,
input [3:0]b,
input [2:0]opcode,
output reg carry,
output reg [3:0]op);
reg [4:0]temp;
localparam ADD = 3'b000,
               SUB = 3'b001,
               AND = 3'b010,
               OR  = 3'b011,
               XOR = 3'b100,
               NOT = 3'b101,
               SHL = 3'b110,
               SHR = 3'b111;
always @(*)begin
op = 4'b0000;
carry= 1'b0;

case(opcode)

ADD:begin
temp= a+b;
carry = temp[4];
op=temp[3:0];
end

SUB:begin
temp=a-b;
op=temp[3:0];
carry=temp[4];
end

AND:begin
carry=0;
op=a&b;
end

OR:begin
op=a|b;
end

XOR:begin
op=a^b;
carry=0;
end

NOT:begin
op=~a;
carry=0;
end

SHL:begin
temp = a<<b;
carry=temp[4];
op=temp[3:0];
end

SHR:begin
temp = a>>b;
carry=0;
end

default:begin
op=4'b0000;
carry=1'b0;
end
endcase
end
endmodule


