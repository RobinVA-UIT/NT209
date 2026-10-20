.section .data
    prompt: .string "Enter a string: "

.section .bss
    .lcomm input, 5
    .lcomm reversed_input, 5

.section .text
    .globl _start

_start:
    
    /* Print prompt */
    movb $4, %al
    movb $1, %bl
    movb $16, %dl
    movl $prompt, %ecx
    int $0x80

    /* Get input */
    movb $3, %al
    movb $0, %bl
    movb $5, %dl
    movl $input, %ecx
    int $0x80
    
    movl $5, %esi
    xorl %edx, %edx
    movl $input, %ecx
    xorl %eax, %eax

    _loop:
        movb -1(%esi, %ecx), %al
        movb %al, reversed_input(%edx)
        decl %esi
        incb %dl
        cmpl $0, %esi
        jne _loop

    _print:
        movb $4, %al
        movb $1, %bl
        movb $5, %dl
        movl $reversed_input, %ecx
        int $0x80
    
    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80
