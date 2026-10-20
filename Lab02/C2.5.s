.section .data
    prompt_1: .string "Nhap chuoi (4 ki tu): "
    prompt_2: .string "Nhap n (0-9): "

.section .bss
    .lcomm n, 1
    .lcomm input, 5 /* +1 to handle '\n' */
    .lcomm encrypted, 4

.section .text
    .globl _start

_start:
    
    movl $4, %eax
    movl $1, %ebx
    movl $prompt_1, %ecx
    movl $22, %edx
    int $0x80

    movl $3, %eax
    movl $0, %ebx
    movl $input, %ecx
    movl $5, %edx
    int $0x80
    
    movl $4, %eax
    movl $1, %ebx
    movl $prompt_2, %ecx
    movl $14, %edx
    int $0x80

    movl $3, %eax
    movl $0, %ebx
    movl $n, %ecx
    movl $1, %edx
    int $0x80

    subb $'0', n /* convert ascii => int */
   
    xorl %esi, %esi /* i = 0 */
    xorl %eax, %eax

    _loop:
        /* div cmd:
            higher dividend: edx
            lower dividend: eax
           after div:
            remainder: edx
            result: eax
           
           Firstly, original_char should be subtracted by 65
                char = original_char - 65
           To do turn-around Caesar, we need to get (char mod 26)
           The result will be set in edx
           Then, edx += 65, and assign it to the result buffer
        */
        movb input(%esi), %al /* al = input[i] */
        subb $65, %al /* al -= 65 */
        addb n, %al /* al += n */
        xorl %edx, %edx /* higher dividend = 0 */
        movl $26, %ebx /* ebx = 26*/
        div %ebx /* eax /= ebx */

        addl $65, %edx /* edx (a.k.a enc_char) += 65 */
        movl %edx, encrypted(%esi) /* encrypted[i] = enc_char */

        incl %esi /* ++i */
        /* if (i == 4) break */
        cmpl $4, %esi
        jne _loop

        
    movl $4, %eax
    movl $1, %ebx
    movl $encrypted, %ecx
    movl $4, %edx
    int $0x80
    

    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80
