// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire [0:0] sel,     // Selecciona la entrada: 0 para in0, 1 para in1
    input wire [0:0] in0,     // Entrada 0
    input wire [0:0] in1,     // Entrada 1
    output reg [0:0] out      // Salida
);

    always @(*) begin
        if (sel == 1'b0)
            out = in0;
        else
            out = in1;
    end

endmodule