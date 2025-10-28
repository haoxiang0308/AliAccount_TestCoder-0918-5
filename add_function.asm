section .text
    global add_numbers

; Function: add_numbers
; Takes two integer arguments and returns their sum
; For x86-64, first argument is in rdi, second in rsi
add_numbers:
    mov rax, rdi    ; Move first argument to rax
    add rax, rsi    ; Add second argument to rax
    ret             ; Return, result is in rax