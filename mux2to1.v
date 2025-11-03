// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire [0:0] A,    // Entrada A
    input wire [0:0] B,    // Entrada B
    input wire SEL,        // Seleccionador
    output reg Y          // Salida
);

    always @(*) begin
        if (SEL == 1'b0)
            Y = A;
        else
            Y = B;
    end

endmodule