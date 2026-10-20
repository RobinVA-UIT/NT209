.section .data
    prompt: .string "Enter a number (1-digit): "
    max: .string "Max:  "
.section .bss
    .lcomm input, 2
    .lcomm currMax, 1

.section .text
    .globl _start

_start:
    movb $0, (currMax) /* currMax = 0 */
    
    xorl %edi, %edi /* i = 0 */

    _input_loop:
        cmpl $5, %edi /* if(i == 5) break */
        je _finish

        /* print prompt */
        movl $4, %eax
        movl $1, %ebx
        movl $prompt, %ecx
        movl $26, %edx
        int $0x80

        /* get input */
        movl $3, %eax
        movl $0, %ebx
        movl $input, %ecx
        movl $2, %edx
        int $0x80
        
        addl $1, %edi /* ++i */

        subb $'0', (input) /* convert to number */
        movb (input), %al /* al = input */
        cmpb currMax, %al /* if(al > currMax) currMax = al */
        jg _assign
        jmp _input_loop

    _assign:
        movb %al, currMax /* currMax = al */
        jmp _input_loop

    _finish:
        movl $max, %ebx /* ebx = *max */
        movb (currMax), %al /* al = currMax */
        addb $'0', %al /* convert to ascii for printing */
        movb %al, 5(%ebx) /* max[5] = al */

        /* print result */
        movl $4, %eax
        movl $1, %ebx
        movl $max, %ecx
        movl $6, %edx
        int $0x80

    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80

