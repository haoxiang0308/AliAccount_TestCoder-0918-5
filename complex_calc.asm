; x86汇编程序：使用寄存器进行复杂计算
section .data
    msg db 'Calculation completed', 0xA    ; 输出消息
    msg_len equ $ - msg                   ; 消息长度

section .bss
    ; 预留空间用于存储结果
    result resd 1

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 15      ; 将15加载到eax
    mov ebx, 25      ; 将25加载到ebx
    mov ecx, 30      ; 将30加载到ecx
    mov edx, 10      ; 将10加载到edx

    ; 执行计算: (eax + ebx) + (ecx - edx)
    add eax, ebx     ; eax = eax + ebx = 15 + 25 = 40
    sub ecx, edx     ; ecx = ecx - edx = 30 - 10 = 20
    add eax, ecx     ; eax = eax + ecx = 40 + 20 = 60

    ; 将最终结果存储到内存
    mov [result], eax ; result = 60

    ; 进一步计算：将结果与寄存器中的值相加
    mov ebx, [result] ; 将result加载到ebx
    add ebx, 5        ; ebx = ebx + 5 = 60 + 5 = 65
    mov eax, ebx      ; 将最终结果复制到eax

    ; 存储最终结果
    mov [result], eax ; result = 65

    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    xor ebx, ebx     ; 退出状态为0
    int 0x80         ; 调用内核