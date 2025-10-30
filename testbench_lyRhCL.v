// Bancada de testes para o flip-flop D
`timescale 1ns/1ps

module testbench;
    reg clk;
    reg reset;
    reg d;
    wire q;
    
    // Instanciar o módulo a ser testado
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Gerar clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Clock com período de 10 unidades de tempo
    end
    
    // Testar o flip-flop
    initial begin
        // Inicializar sinais
        reset = 1;
        d = 0;
        
        // Esperar um ciclo de clock com reset ativo
        #10;
        
        // Desativar reset
        reset = 0;
        
        // Aplicar diferentes valores de entrada
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Testar com reset no meio
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Finalizar simulação
        #20 $finish;
    end
    
    // Monitorar os sinais
    initial begin
        $monitor("Tempo=%0t | Reset=%b | D=%b | Q=%b", $time, reset, d, q);
    end
    
    // Arquivo de saída VCD para visualização
    initial begin
        $dumpfile("flipflop_test.vcd");
        $dumpvars(0, testbench);
    end
endmodule