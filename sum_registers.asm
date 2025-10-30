; x86 Assembly program to calculate sum using registers
; This program adds two numbers stored in registers and stores the result

section .data
    num1 dd 10          ; First number (32-bit integer)
    num2 dd 25          ; Second number (32-bit integer)
    result dd 0          ; Storage for the result

section .text
    global _start

_start:
    ; Load the first number into EAX register
    mov eax, [num1]
    
    ; Load the second number into EBX register
    mov ebx, [num2]
    
    ; Add the two numbers (EAX = EAX + EBX)
    add eax, ebx
    
    ; Store the result in the memory location
    mov [result], eax
    
    ; Exit the program
    mov ebx, 0         ; Exit status
    mov eax, 1         ; System call number for exit
    int 0x80           ; Call kernel