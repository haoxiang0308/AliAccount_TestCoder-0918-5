section .data
    ; Variáveis declaradas na seção de dados
    num1 dd 10          ; Declara uma variável de 32 bits com valor 10
    num2 dd 20          ; Declara uma variável de 32 bits com valor 20
    result dd 0          ; Declara uma variável de 32 bits para armazenar o resultado
    msg db 'Memory access example', 0xA, 0  ; Mensagem para demonstração

section .bss
    ; Seção para variáveis não inicializadas
    buffer resb 10      ; Reserva 10 bytes sem inicializar

section .text
    global _start

_start:
    ; Exemplo de armazenamento em memória
    mov eax, [num1]     ; Carrega o valor de num1 para eax
    mov ebx, [num2]     ; Carrega o valor de num2 para ebx
    add eax, ebx        ; Soma os dois valores
    mov [result], eax   ; Armazena o resultado na variável result
    
    ; Exemplo de armazenamento direto em memória
    mov ecx, 100        ; Carrega valor 100 em ecx
    mov [buffer], ecx   ; Armazena ecx no buffer (primeiros 4 bytes)
    
    ; Exemplo de acesso a memória usando endereços relativos
    mov edx, 200        ; Carrega valor 200 em edx
    mov [buffer + 4], edx  ; Armazena edx nos bytes 4-7 do buffer
    
    ; Fim do programa (sair com código 0)
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; código de saída 0
    int 0x80            ; chama interrupção do sistema