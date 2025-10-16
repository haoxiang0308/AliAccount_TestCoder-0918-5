; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, 15          ; 第一个数字
    mov ebx, 25          ; 第二个数字
    
    ; 执行加法运算
    add eax, ebx         ; eax = eax + ebx
    
    ; 将结果存储到内存
    mov [result], eax
    
    ; 退出程序
    mov eax, 1           ; sys_exit
    mov ebx, 0           ; exit status
    int 0x80