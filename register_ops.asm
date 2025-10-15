; x86汇编程序：使用多个寄存器进行计算
section .data
    ; 定义一些初始值
    val1 dd 100
    val2 dd 50
    val3 dd 25
    val4 dd 5

section .bss
    ; 预留空间存储计算结果
    final_result resd 1

section .text
    global _start

_start:
    ; 将初始值加载到不同的寄存器
    mov eax, [val1]   ; eax = 100
    mov ebx, [val2]   ; ebx = 50
    mov ecx, [val3]   ; ecx = 25
    mov edx, [val4]   ; edx = 5

    ; 执行一系列计算
    ; 计算: (val1 / val4) + (val2 - val3) * 2
    mov esi, eax      ; 保存val1到esi
    xor edx, edx      ; 清零edx（准备做除法）
    mov eax, esi      ; eax = val1
    div dword [val4]  ; eax = eax / val4 = 100 / 5 = 20
    mov edi, eax      ; 保存除法结果到edi

    ; 计算 (val2 - val3)
    mov eax, [val2]   ; eax = val2 = 50
    sub eax, [val3]   ; eax = eax - val3 = 50 - 25 = 25

    ; 将结果乘以2
    shl eax, 1        ; eax = eax * 2 = 25 * 2 = 50 (使用左移位操作)

    ; 将两部分结果相加
    add eax, edi      ; eax = eax + edi = 50 + 20 = 70

    ; 存储最终结果
    mov [final_result], eax  ; final_result = 70

    ; 程序退出
    mov eax, 1        ; sys_exit系统调用号
    xor ebx, ebx      ; 退出状态为0
    int 0x80          ; 调用内核