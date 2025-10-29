section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (10 + 20 = 30)
    
    ; 将结果保存到ECX寄存器
    mov ecx, eax     ; ECX现在包含和 (30)
    
    ; 程序退出，返回码为EAX的值
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核