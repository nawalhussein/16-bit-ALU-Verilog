module alu
(input
cin, pass_a, pass_b, 
[3:0] a,b,
[1:0] opcode,
output reg
[3:0] out,cout);

always @(*) begin

if(pass_a) out=a;
else if(pass_b) out=b;
else begin
case(opcode) 
2'b00:
begin out=a&b; end
2'b01:
begin {cout,out}=a+b+cin; end
2'b10:
begin {cout,out}=a-b; end
2'b11:
begin 
out= ^b;
end
default: begin out=0; cout=0; end
endcase 
end
end
endmodule