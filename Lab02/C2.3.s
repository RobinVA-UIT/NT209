.section .data
    in_nhap:
        .string "Enter a number: "
    len_nhap:
        .int 16
    sum:
        .int 0

.section .bss
    .lcomm input, 2
    .lcomm out, 1
.section .text
.globl _start

_start:
    movl $4, %edi

_loop_nhap:

    //in
    movl $4, %eax
    movl $1, %ebx
    movl $in_nhap, %ecx
    movl len_nhap, %edx
    int $0x80

    //nhap vao input
    movl $3, %eax
    movl $0, %ebx
    movl $input, %ecx
    movl $2, %edx
    int $0x80

    //chuyen ascii sang so nguyen sub48 roi cong vao sum
    movl $input, %esi
    movl $0, %eax
    movb (%esi), %al
    subl $48, %eax
    addl %eax, sum

    //kiem tra dieu kien lap
    subl $1, %edi
    cmpl $0, %edi
    jg _loop_nhap

    //chia trung binh
    movl sum, %eax
    shrl $2, %eax
    
    //chuyen lai asciic roi in
    addl $48, %eax
    movb %al, out
    
    movl $4, %eax
    movl $1, %ebx
    movl $out, %ecx
    movl $1, %edx
    int $0x80

    //thoat
    movl $1, %eax
    int $0x80

