section .data
    ; 数据段（如果需要）

section .text
    global _start

_start:
    ; 使用寄存器进行求和计算
    mov eax, 10      ; 将10放入eax寄存器
    mov ebx, 20      ; 将20放入ebx寄存器
    mov ecx, 30      ; 将30放入ecx寄存器
    mov edx, 40      ; 将40放入edx寄存器

    ; 将寄存器中的值相加
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100

    ; 结果现在存储在eax寄存器中 (eax = 100)

    ; 退出程序
    ; 在Linux中，使用系统调用退出
    mov ebx, eax     ; 将结果作为退出状态码
    mov eax, 1       ; 系统调用号1是sys_exit
    int 0x80         ; 调用内核