// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire I0,    // Entrada 0
    input wire I1,    // Entrada 1
    input wire S,     // Seleccionador
    output wire Y     // Salida
);

    // Implementación del multiplexor
    assign Y = S ? I1 : I0;

endmodule