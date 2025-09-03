module md5_padding (
    input clk,
    input rst,

    // Interface de controle                        
    input start,                      // Inicia o processo de padding
    input [31:0] message_len_bytes,   // Comprimento da mensagem original em bytes

    // Interface para receber a mensagem (ex: de uma FIFO ou memÃ³ria)
    input [7:0] message_byte_in,
    input message_byte_valid,         // '1' quando message_byte_in Ã© vÃ¡lido
    output reg message_byte_ready,    // '1' para indicar que podemos aceitar um novo byte

    // SaÃ­da para o core MD5
    output reg [511:0] padded_block_out, // Bloco de 512 bits pronto
    output reg padded_block_valid,   // '1' quando um bloco estÃ¡ pronto na saÃ­da
    input padded_block_ready,         // Core MD5 sinaliza que aceitou o bloco

    output reg padding_done           // '1' quando todo o processo terminou
);
endmodule
