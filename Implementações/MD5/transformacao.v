module transformacao (
    input  [511:0] entrada,
    input  [5:0]   i,
    output reg [31:0] saida
);
    reg [3:0] index;

    always @(*) begin
        if (i <= 15)
            index = i % 16;
        else if (i >= 16 && i <= 31)
            index = (5 * i + 1) % 16;
        else if (i >= 32 && i <= 47)
            index = (3 * i + 5) % 16;
        else if (i >= 48 && i <= 63)
            index = (7 * i) % 16;
        else
            index = 0;
    end

    always @(*) begin
        case (index)
            4'd0:   saida = entrada[31:0];
            4'd1:   saida = entrada[63:32];
            4'd2:   saida = entrada[95:64];
            4'd3:   saida = entrada[127:96];
            4'd4:   saida = entrada[159:128];
            4'd5:   saida = entrada[191:160];
            4'd6:   saida = entrada[223:192];
            4'd7:   saida = entrada[255:224];
            4'd8:   saida = entrada[287:256];
            4'd9:   saida = entrada[319:288];
            4'd10:  saida = entrada[351:320];
            4'd11:  saida = entrada[383:352];
            4'd12:  saida = entrada[415:384];
            4'd13:  saida = entrada[447:416];
            4'd14:  saida = entrada[479:448];
            4'd15:  saida = entrada[511:480];
            default: saida = 32'b0;
        endcase
    end

endmodule