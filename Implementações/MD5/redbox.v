module redbox(A, B, C, D, i, entrada, saida);
    
    input  [511:0] entrada;
    input  [31:0] A;
    input  [31:0] B;
    input  [31:0] C;
    input  [31:0] D;
    input  [5:0]  i;

    output [31:0] saida; 

    wire [31:0] F, T, s1, s2, s3, s3_unshifed, X, K;
    wire [5:0] r;
    wire cout1, cout2, cout3, cout4;

    function [31:0] rotate(input [31:0] x, input [5:0] round);
        begin
            if (round < 16)
                case(round[1 : 0])
                    0: rotate = {x[24 : 0], x[31 : 25]}; // Rotação de 7 bits
                    1: rotate = {x[19 : 0], x[31 : 20]}; // Rotação de 12 bits
                    2: rotate = {x[14 : 0], x[31 : 15]}; // Rotação de 17 bits
                    3: rotate = {x[09 : 0], x[31 : 10]}; // Rotação de 22 bits
                endcase
            else if ((round >= 16) && (round < 32))
                case(round[1 : 0])
                    0: rotate = {x[26 : 0], x[31 : 27]}; // Rotação de 5 bits
                    1: rotate = {x[22 : 0], x[31 : 23]}; // Rotação de 9 bits
                    2: rotate = {x[17 : 0], x[31 : 18]}; // Rotação de 14 bits
                    3: rotate = {x[11 : 0], x[31 : 12]}; // Rotação de 20 bits
                endcase
            else if ((round >= 32) && (round < 48))
                case(round[1 : 0])
                    0: rotate = {x[27 : 0], x[31 : 28]}; // Rotação de 4 bits
                    1: rotate = {x[20 : 0], x[31 : 21]}; // Rotação de 11 bits
                    2: rotate = {x[15 : 0], x[31 : 16]}; // Rotação de 16 bits
                    3: rotate = {x[08 : 0], x[31 : 09]}; // Rotação de 23 bits
                endcase
            else // (round >= 48)
                case(round[1 : 0])
                    0: rotate = {x[25 : 0], x[31 : 26]}; // Rotação de 6 bits
                    1: rotate = {x[21 : 0], x[31 : 22]}; // Rotação de 10 bits
                    2: rotate = {x[16 : 0], x[31 : 17]}; // Rotação de 15 bits
                    3: rotate = {x[10 : 0], x[31 : 11]}; // Rotação de 21 bits
                endcase
        end
    endfunction // rotate  

    tabelaK tableK_inst (
        .i(i),
        .K(K)
    );
    
    tabelaR tableR_inst (
        .i(i),
        .r(r)
    );
    
    FuncaoF funcao_inst (
        .B(B),
        .C(C),
        .D(D),
        .i(i),
        .F(F)
    );
    
    transformacao transf_inst (
        .entrada(entrada),
        .i(i),
        .saida(T)
    );

    ripple_carry_adder_32bit rippler_inst1 (
        .a(F),
        .b(A),
        .cin(0),
        .sum(s1),
        .cout(cout1)
    );

    ripple_carry_adder_32bit rippler_inst2 (
        .a(s1),
        .b(T),
        .cin(cout1),
        .sum(s2),
        .cout(cout2)
    );

    ripple_carry_adder_32bit rippler_inst3 (
        .a(s2),
        .b(K),
        .cin(cout2),
        .sum(s3_unshifed),
        .cout(cout3)
    );

     //assign s3 = (s3_unshifed << r) | (s3_unshifed >> (32 - r)); //uma rotação que combina um shift pra esquerda com um pra direita
     assign s3 = rotate(s3_unshifed, r);
 

     ripple_carry_adder_32bit rippler_inst4 (
        .a(s3),
        .b(B),
        .cin(cout3),
        .sum(X),
        .cout(cout4)
    );

    assign saida = X;
endmodule