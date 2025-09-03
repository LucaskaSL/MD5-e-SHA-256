module ripple_carry_adder_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);

  wire [31:0] carry;
  genvar i; //troquei de integer para genvar

  full_adder fa0 (a[0], b[0], cin, sum[0], carry[0]);

  generate
    for (i = 1; i < 32; i = i + 1) begin
      full_adder fa (a[i], b[i], carry[i-1], sum[i], carry[i]);
    end
  endgenerate

   assign cout = carry[31]; //coloquei assign

endmodule