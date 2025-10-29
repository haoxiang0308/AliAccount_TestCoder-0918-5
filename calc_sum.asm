section .data
    ; 数据段（可选）

section .text
    global _start

_start:
    ; 使用不同的寄存器执行加法运算
    mov edi, 5       ; 将5放入EDI寄存器
    mov esi, 15      ; 将15放入ESI寄存器
    add edi, esi     ; EDI = EDI + ESI (5 + 15 = 20)
    
    ; 将结果保存到其他寄存器
    mov edx, edi     ; 将结果保存到EDX寄存器
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态码
    int 0x80         ; 调用内核