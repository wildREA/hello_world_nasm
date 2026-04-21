section .data
msg     db "Hello, Assembly!", 0xA
len     equ $ - msg

section .text
global  _start

;[label:]   mnemonic    [operands]    [;comment]
_start:
    mov     eax, 4      ; sys_write (system call number)
    mov     ebx, 1      ; file descriptor (1 = stdout)
    mov     ecx, msg    ; pointer to buffer (message address)
    mov     edx, len    ; number of bytes to write
    int     0x80        ; call kernel

    mov     eax, 1      ; sys_exit (system call number)
    mov     ebx, 0      ; file descriptor (0 = exit code)
    int     0x80        ; call kernel
