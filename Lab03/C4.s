// Cong thuc tinh:
// (y / 10) - (x - 1)/10
// Chia lay phan nguyen
.section .data
    prompt_x: .string "Enter x: "
    prompt_y: .string "Enter y: "
    output: .string "Count 10x:  "
.section .bss
    .lcomm x, 3
    .lcomm y, 3
.section .text
    .globl _start

_start:
    //get X
    movl $4, %eax
    movl $1, %ebx
    movl $prompt_x, %ecx
    movl $9, %edx
    int $0x80

    movl $3, %eax
    movl $0, %ebx
    movl $x, %ecx
    movl $3, %edx
    int $0x80

    //get Y
    movl $4, %eax
    movl $1, %ebx
    movl $prompt_y, %ecx
    movl $9, %edx
    int $0x80

    movl $3, %eax
    movl $0, %ebx
    movl $y, %ecx
    movl $3, %edx
    int $0x80

    //convert x and y to num

    movb x, %al /* al = 1st byte */
    subb $'0', %al /* convert to num */
    movzbl %al, %eax /* zero-extended */
    imull $10, %eax /* al *= 10 */
    addb x+1, %bl /* bl = 2nd byte */
    subb $'0', %bl /* convert to num */
    // Save to x 
    addb %bl, %al
    movb %al, x

    xorl %ebx, %ebx
    movb y, %al /*al = 1st byte*/
    subb $'0', %al /* convert to num */
    movzbl %al, %eax /* zero-extended */
    imull $10, %eax /* al *= 10 */
    addb y+1, %bl /* bl = 2nd byte */
    subb $'0', %bl /* convert to num */
    //Save to y
    addb %bl, %al 
    movb %al, y 

    //divisor = ebx = 10
    movl $10, %ebx
    
    //Set edx = 0, and eax = y to perform division on ebx (10)
    xorl %edx, %edx
    xorl %eax, %eax
    movb y, %al
    divl %ebx
    movl %eax, %ecx

    //Set edx = 0, and eax = x-1 to perform division on ebx (10)
    xorl %edx, %edx
    xorl %eax, %eax
    movb x, %al
    subb $1, %al
    divl %ebx
    subl %eax, %ecx
    //Convert to ascii for printing purpose
    addb $'0', %cl

    //Move result to the output
    movl $output, %ebx
    movb %cl, 11(%ebx)

    movl $4, %eax
    movl $1, %ebx
    movl $output, %ecx
    movl $12, %edx
    int $0x80

    movl %ebp, %esp
    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80
