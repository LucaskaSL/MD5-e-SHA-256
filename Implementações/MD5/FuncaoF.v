module FuncaoF(
    input  [31:0] B,
    input  [31:0] C,
    input  [31:0] D,
    input  [5:0]  i,
    output reg [31:0] F
);

    always @(*) begin
        if (i < 16)
            F = (B & C) | ((~B) & D); 
        else if (i >= 16 && i < 32)
            F = (B & D) | ((~D) & C);
        else if (i >= 32 && i <= 47)
            F = B ^ C ^ D;
        else if (i >= 48)
            F = C ^ (B | (~D));

    end

endmodule

module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
  assign sum  = a ^ b ^ cin; //coloquei assign
  assign cout = (a & b) | (cin & (a ^ b)); //coloquei assign
endmodule