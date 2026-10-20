.section .data
    input_mssv: .string "Nhap MSSV: "
    output_nam: .ascii "Sinh vien nam:  \n" /* Two more space intentionally added for adding result */

.section .bss
    .lcomm mssv, 10
    .lcomm sbd, 7 /* 6 char for number + 1 char for newline '\n' */

.section .text
    .globl _start
_start:

    /* Prompt */
    movl $4, %eax
    movl $1, %ebx
    movl $input_mssv, %ecx
    movl $11, %edx
    int $0x80

    /* Get mssv input */
    movl $3, %eax
    movl $0, %ebx
    movl $mssv, %ecx
    movl $10, %edx
    int $0x80

    /* esi = &mssv, edi = &sbd */
    movl $mssv, %esi
    movl $sbd, %edi

    /* Move each char to sbd */
    movb (%esi), %al
    movb %al, (%edi)

    movb 1(%esi), %al
    movb %al, 1(%edi)

    /* To skip "52", jump from index 1 to 4, skip index 2 and 3 */
    movb 4(%esi), %al
    movb %al, 2(%edi)

    movb 5(%esi), %al
    movb %al, 3(%edi)

    movb 6(%esi), %al
    movb %al, 4(%edi)

    movb 7(%esi), %al
    movb %al, 5(%edi)

    movb $10, 6(%edi) /* newline \n */

    /* Print sbd */
    movl $4, %eax
    movl $1, %ebx
    movl $sbd, %ecx
    movl $7, %edx
    int $0x80

    
    movb (%esi), %al /* al = mssv[0] */
    subb $'0', %al /* convert al from ascii to int */
    /* mulb: multiply %al to the specified register */
    movb $10, %bl  /* bl = 10 */
    mulb %bl /* al = al * bl = al * 10 */
    movb 1(%esi), %bl /* bl = mssv[1] */
    subb $'0', %bl /* convert bl from ascii to int */
    addb %bl, %al /* al += int mssv[1] */

    /* Year of Study = 27 - al */
    movb $27, %bl /* bl = 27 */
    subb %al, %bl /* al -= bl */
    addb $'0', %bl /* ascii -> int */

    movl $output_nam, %edi /* edi = &output_nam */
    movb %bl, 15(%edi) /* add calculation result to the end of output_nam */

    /* print output_nam */
    movl $4, %eax
    movl $1, %ebx
    movl $output_nam, %ecx
    movl $17, %edx
    int $0x80

    movl $1, %eax
    xorl %ebx, %ebx
    int $0x80
