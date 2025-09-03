module combine_tb;
    reg         clk;
    reg         rst;
    reg [511:0] entrada;
    wire [127:0] saida;

    combine dut (
        .clk(clk),
        .rst(rst),
        .entrada(entrada),
        .saida(saida)
    );

    initial clk = 1'b0;
    always #10 clk = ~clk;

    initial begin
        $display("Iniciando a simulação do combine_tb...");

        rst = 1'b1;
        entrada = 512'b0; 
        #25; 

        rst = 1'b0;
        $display("Reset liberado, o cálculo deve começar.");

	
//        string INsexto= "AMOAUNIVERSIDADEFEDERALDESERGIPE";
		
        entrada = "AMOAUNIVERSIDADEFEDERALDESERGIPE";
	//entrada = 512'h7061646469676E8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003800000000000000;
	
        #1500;
        //repeat(70) @(posedge clk);

        $display("Simulação finalizada. Saída = %h", saida);
        $finish;
    end

endmodule