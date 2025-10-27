section .data
    ; 定义要相加的数字
    num1 dd 10
    num2 dd 20
    num3 dd 30

section .bss
    result resd 1    ; 为结果预留空间

section .text
    global _start

_start:
    ; 将数字加载到寄存器中并计算和
    mov eax, [num1]   ; 将num1加载到eax寄存器
    add eax, [num2]   ; 将num2加到eax寄存器
    add eax, [num3]   ; 将num3加到eax寄存器
    
    ; 将结果存储到内存中
    mov [result], eax
    
    ; 退出程序
    mov ebx, 0        ; 退出状态
    mov eax, 1        ; 系统调用号 (sys_exit)
    int 0x80          ; 调用内核