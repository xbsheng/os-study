; 简单的引导扇区程序
; 在QEMU中运行

BITS 16
ORG 0x7C00

start:
    ; 设置段寄存器
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    ; 清屏
    mov ax, 0x0003
    int 0x10

    ; 显示消息
    mov si, msg
    call print_string

    ; 无限循环
halt:
    hlt
    jmp halt

print_string:
    pusha
    mov ah, 0x0E
.loop:
    lodsb
    cmp al, 0
    je .done
    int 0x10
    jmp .loop
.done:
    popa
    ret

msg db 'Hello from Boot Sector!', 0x0D, 0x0A, 'Welcome to OS Development!', 0x0D, 0x0A, 0

; 填充到510字节
times 510-($-$$) db 0

; 引导扇区标识
dw 0xAA55
