; x86汇编程序 - 使用寄存器计算和
section .data
    ; 定义一些数字用于计算
    num1 dd 25
    num2 dd 15
    num3 dd 10

section .bss
    ; 为结果预留空间
    result resd 1

section .text
    global _start

_start:
    ; 将数字加载到寄存器中进行计算
    mov eax, [num1]   ; 将num1加载到eax寄存器 (25)
    add eax, [num2]   ; 将num2加到eax寄存器 (25 + 15 = 40)
    add eax, [num3]   ; 将num3加到eax寄存器 (40 + 10 = 50)
    
    ; 也可以使用其他寄存器进行中间计算
    mov ebx, 5        ; 额外的数字
    add eax, ebx      ; 将额外数字加到总和中 (50 + 5 = 55)
    
    ; 将最终结果保存到内存
    mov [result], eax ; 保存最终和到内存位置
    
    ; 程序正常退出
    mov eax, 1        ; sys_exit系统调用号
    mov ebx, 0        ; 退出状态码
    int 0x80          ; 调用内核