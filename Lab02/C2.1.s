.section .data
    str: .string "NT209UIT\0"

.section .bss
    .lcomm result, 4

.section .text
    .globl _start
_start:
    xorl %esi, %esi /*i = 0*/

    loop:
        movb str(%esi) , %al /* al = str[i]*/
        cmpb $0, %al /* if(al == '\0')*/
        je end /* if yes: jump to end */
        incl %esi /* i++ */
        jmp loop; /* else: loop again */

    end: /* print result */
        addl $'0', %esi /* convert from ascii to int via adding '0' */
        movl %esi, result 
        movl $4, %eax
        movl $1, %ebx
        movl $result, %ecx
        movl $1, %edx
        int $0x80

        movl $1, %eax
        xorl %ebx, %ebx
        int $0x80
