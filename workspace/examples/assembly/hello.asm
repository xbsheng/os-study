; Hello World in x86 Assembly
; 使用系统调用在Linux上输出Hello World

section .text
    global _start

_start:
    ; 系统调用: write(fd, buf, count)
    mov eax, 4      ; sys_write
    mov ebx, 1      ; stdout
    mov ecx, msg    ; 消息地址
    mov edx, len    ; 消息长度
    int 0x80        ; 系统调用

    ; 系统调用: exit(status)
    mov eax, 1      ; sys_exit
    mov ebx, 0      ; 退出状态码
    int 0x80        ; 系统调用

section .data
    msg db 'Hello from Assembly!', 0xa  ; 消息 + 换行符
    len equ $ - msg                     ; 计算消息长度
