.section .data
    prompt: .string "Enter a string (<255 chars): "
    res: .string "Number of words: "
.section .bss
    .lcomm input, 1024
    .lcomm cnt, 4

.section .text
    .globl _start

_start:

    /* print prompt */
    movl $4, %eax
    movl $1, %ebx
    movl $prompt, %ecx
    movl $29, %edx
    int $0x80

    /* retrieve input */ 
    movl $3, %eax
    movl $0, %ebx
    movl $input, %ecx
    movl $1024, %edx
    int $0x80

    xorl %edx, %edx /* int cnt = 0 */
    xorl %ebx, %ebx /* bool isInside = 0 */
    xorl %ecx, %ecx /* int i = 0 */

    _loop:
        /* al = input[i] */
        movl %ecx, %eax 
        addl $input, %eax
        movb (%eax), %al

        incl %ecx /* ++i */

        /* if(al == ' ') jump _outside */
        cmpb $' ', %al
        je _outside
        /* else if(al == '\0' || al == '\n') break */
        cmpb $10, %al
        je _finish
        cmpb $'\0', %al
        je _finish

        /* if(inside) continue */
        cmpl $1, %ebx
        je _loop

        /* else: isInside = 1; cnt++ */
        incl %edx
        movl $1, %ebx 
        jmp _loop
        
    _outside:
        /* if already outside: continue */
        cmpl $1, %ebx
        jne _loop

        movl $0, %ebx /* isInside = 0 */
        jmp _loop

    _finish:
        movl %edx, %esi /* save cnt to another reg */

        movl $4, %eax
        movl $1, %ebx
        movl $res, %ecx
        movl $17, %edx
        int $0x80
    
        movl $3, %edi /* i = 3 */
        movl $10, %ebx /* divisor = 10 */
        _convert_to_num:
            xorl %edx, %edx
            movl %esi, %eax
            divl %ebx

            movb %dl, cnt(%edi) /* cnt[i] = esi % 10 */
            movl %eax, %esi /* esi /= 10 */
            addb $'0', cnt(%edi) /* convert to ascii for printing */
           /* if (i == 0) break */
            cmpl $0, %edi 
            je _converted
           /* if (esi == 0) jump _rest */
            cmpl $0, %esi
            je _rest
            decl %edi /* --i */
            jmp _convert_to_num

        _rest:
            decl %edi /* --i */
            /* cnt[i] = '0' */
            movb $0, cnt(%edi) 
            addb $'0', cnt(%edi)
            cmpl $0, %edi
            jne _rest

        _converted:
            movl $4, %eax
            movl $1, %ebx
            movl $cnt, %ecx
            movl $4, %edx
            int $0x80
    
    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80
