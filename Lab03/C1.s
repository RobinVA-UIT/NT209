.section .data
    yes: .string "Tang dan"
    no: .string "Khong tang dan"
    prompt: .string "Enter a number (5-digit): "
.section .bss
    .lcomm input, 5

.section .text
    .globl _start

_start:
    movl $4, %eax
    movl $1, %ebx
    movl $prompt, %ecx
    movl $26, %edx
    int $0x80

    
    movl $3, %eax
    movl $0, %ebx
    movl $input, %ecx
    movl $5, %edx
    int $0x80

    xorl %ecx, %ecx /* i = 0 */
    movl $input, %ebx /* ebx = *input */
    xorl %edx, %edx /* int highest = 0 */
    _loop:
        movl %ecx, %eax /* eax = i */
        addl %ebx, %eax /* eax += *input */

        movb (%eax), %al /* al = input[i] */
        subb $'0', %al /* convert to number */
        
        cmpb %dl, %al /* if(al <= highest) print "No" */
        jle _no

        movb %al, %dl /* highest = al */
        addl $1, %ecx /* i++ */
        cmpl $5, %ecx /* if(i >= 5) print "Yes" */
        jne _loop /* else continue */

    _yes:
        movl $4, %eax
        movl $1, %ebx
        movl $yes, %ecx
        movl $8, %edx
        int $0x80
        jmp _end

    _no:
        movl $4, %eax
        movl $1, %ebx
        movl $no, %ecx
        movl $14, %edx
        int $0x80
        

    _end:
        xorl %ebx, %ebx
        movl $1, %eax
        int $0x80
