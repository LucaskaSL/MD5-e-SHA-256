module combine(
    input clk,
    input rst,
    input [511:0] entrada,
    output reg [127:0] saida
);
    
    reg [6:0] i;
    reg [31:0] A, B, C, D;
    wire [31:0] X;

    reg [31:0] A_init, B_init, C_init, D_init;

    wire [31:0] A_final, B_final, C_final, D_final;
    wire coutA, coutB, coutC, coutD; // Carries das somas finais (não usados, mas necessários)

    redbox funcao_inst (
        .entrada(entrada),
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .i(i),
        .saida(X)
    );
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Valores iniciais padrão do MD5
            A <= 32'h67452301;
            B <= 32'hefcdab89;
            C <= 32'h98badcfe;
            D <= 32'h10325476;
            
            // --- CORREÇÃO: Guarda os valores iniciais no reset ---
            A_init <= 32'h67452301;
            B_init <= 32'hefcdab89;
            C_init <= 32'h98badcfe;
            D_init <= 32'h10325476;
            
            i <= 7'd0;
            saida <= 128'b0;
        end
        else begin
            if (i < 64) begin
                A <= D;
                D <= C;
                C <= B;
                B <= X; 
                i <= i + 1;
            end
            // A atribuição final da 'saida' agora é feita fora do 'always'
            // para usar os somadores combinacionais.
        end
    end

    ripple_carry_adder_32bit final_add_A (
        .a(A), .b(A_init), .cin(1'b0), .sum(A_final), .cout(coutA)
    );
    ripple_carry_adder_32bit final_add_B (
        .a(B), .b(B_init), .cin(1'b0), .sum(B_final), .cout(coutB)
    );
    ripple_carry_adder_32bit final_add_C (
        .a(C), .b(C_init), .cin(1'b0), .sum(C_final), .cout(coutC)
    );
    ripple_carry_adder_32bit final_add_D (
        .a(D), .b(D_init), .cin(1'b0), .sum(D_final), .cout(coutD)
    );

    always @(*) begin
        if (i >= 64) begin
            //saida = {D_final, C_final, B_final, A_final}; // Ordem pode precisar de ajuste (little-endian)
	    saida = {A_final, B_final, C_final, D_final}; //Ordem para o big-endian
        end else begin
            saida = 128'b0; // Durante o cálculo, a saída é 0
        end
    end
    
endmodule