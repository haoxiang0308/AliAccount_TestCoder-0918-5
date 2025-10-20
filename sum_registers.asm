; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 使用寄存器进行求和计算
    mov eax, 10      ; 将10放入eax寄存器
    mov ebx, 20      ; 将20放入ebx寄存器
    mov ecx, 30      ; 将30放入ecx寄存器
    mov edx, 40      ; 将40放入edx寄存器
    
    ; 计算eax + ebx + ecx + edx
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100
    
    ; 将结果存储到内存中
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核