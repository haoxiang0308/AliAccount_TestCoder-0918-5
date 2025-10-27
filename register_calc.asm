; x86汇编程序 - 使用寄存器计算和
section .data
    msg db 'Calculation completed', 0xA
    msg_len equ $ - msg

section .bss
    sum resd 1

section .text
    global _start

_start:
    ; 使用寄存器直接计算和
    mov eax, 5      ; 将第一个数加载到eax
    mov ebx, 10     ; 将第二个数加载到ebx
    mov ecx, 15     ; 将第三个数加载到ecx
    
    ; 将ebx和ecx的值加到eax中
    add eax, ebx    ; eax = eax + ebx (5 + 10 = 15)
    add eax, ecx    ; eax = eax + ecx (15 + 15 = 30)
    
    ; 将结果保存到内存
    mov [sum], eax  ; 保存和到内存位置
    
    ; 输出简单消息 (可选)
    mov edx, msg_len    ; 消息长度
    mov ecx, msg        ; 消息内容
    mov ebx, 1          ; 文件描述符 (stdout)
    mov eax, 4          ; 系统调用号 (sys_write)
    int 0x80            ; 调用内核
    
    ; 程序退出
    mov eax, 1      ; 系统调用号 (sys_exit)
    mov ebx, 0      ; 退出状态
    int 0x80        ; 调用内核