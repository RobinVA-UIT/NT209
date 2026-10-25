.section .data
    prompt: .string "Nhap nam sinh (4 ki tu): "
    grad: .string "Da tot nghiep\n"
    study: .string "Dang hoc tai UIT\n"
    notJoin: .string "Chua vao UIT\n"
    output_age: .string "Tuoi:   "
    expect_grad: .string "\nNam du kien TN:     "
    already_grad: .string "\nNam da TN:     "
    expect_join: .string "\nNam du kien vao UIT:     "
.section .bss
    .lcomm input, 5
.section .text
    .globl _start
_start:
    // Create two int-size spaces for variables
    pushq %rbp
    movq %rsp, %rbp
    subq $8, %rsp

    //Print prompt
    movl $4, %eax
    movl $1, %ebx
    movl $prompt, %ecx
    movl $25, %edx
    int $0x80

    //Get input
    movl $3, %eax
    movl $0, %ebx
    movl $input, %ecx
    movl $5, %edx
    int $0x80
    
    //Loop to get birth year
    xorl %ecx, %ecx /* ecx = birthYear = 0 */
    xorl %edi, %edi /* edi = i = 0 */
    xorl %ebx, %ebx /* ebx = %bl = 0 */
    _birth_loop:
        imull $10, %ecx /* birthYear *= 10 */
        movb input(%edi), %bl /* %bl =  input[i] */
        subb $'0', %bl /* convert %bl from ASCII to number */
        addl %ebx, %ecx /* birthYear += %bl */
        
        incl %edi /* ++i */
        //while(i < 4) do _birth_loop
        cmpl $4, %edi 
        jne _birth_loop

    //[rsp - 4] = birthYear
    movl %ecx, -4(%rsp)

    //Calculate age
    movl $2026, %ebx /* ebx = 2026 (current year) */
    subl %ecx, %ebx /* ebx -= birthYear */
    movl %ebx, -8(%rsp) /* age = [rsp - 8] = ebx */

    //if(age < 18) jump _notjoin
    cmpl $18, %ebx
    jl _notjoin
    //else if(age > 22) jump _grad
    cmpl $22, %ebx
    jg _grad

    //else print("Dang hoc tai UIT");
    movl $4, %eax
    movl $1, %ebx
    movl $study, %ecx
    movl $17, %edx
    int $0x80
    jmp _print_age

    //age < 18:
    _notjoin:
        //print("Chua vao UIT")
        movl $4, %eax
        movl $1, %ebx
        movl $notJoin, %ecx
        movl $13, %edx
        int $0x80
        jmp _print_age
    
    //age > 22:
    _grad:
        //print("Da tot nghiep")
        movl $4, %eax
        movl $1, %ebx
        movl $grad, %ecx
        movl $14, %edx
        int $0x80
        
    _print_age:
        //Perform division with divl command
        xorl %edx, %edx
        movl -8(%rsp), %eax /* dividend = age */
        movl $10, %esi /* divisor = 10 */
        divl %esi /* edx = dl = (age % 10), eax = al = (age / 10) */

        //output_age[6] = convert_to_ascii(al)
        addb $'0', %al
        movb %al, output_age + 6

        //output_age[7] = convert_to_ascii(dl)
        addb $'0', %dl
        movb %dl, output_age + 7

        //Print output_age
        movl $4, %eax
        movl $1, %ebx
        movl $output_age, %ecx
        movl $8, %edx
        int $0x80

    //====Determine what to print?====
    //1. Expected join year (age < 18)
    //2. Graduated year (age > 22)
    //3. Expected graduation year (else)
    movl -8(%rsp), %eax /* eax = age */
    //if(age < 18) jump _print_expect_join 
    cmpl $18, %eax 
    jl _print_expect_join
    //else if(age > 22) jump _print_already_grad
    cmpl $22, %eax
    jg _print_already_grad

    //else
    movl -4(%rsp), %eax /* eax = birthYear*/
    addl $22, %eax /* eax = birthYear + 22 */
    movl $20, %edi /* i = 20 (starting from the end of string) */
    _expect_grad_year_loop:
        xorl %edx, %edx
        //esi was already = 10
        divl %esi /* eax /= 10, edx (dl) %= 10 */
        //expect_grad[i] = convert_to_ascii(dl)
        addb $'0', %dl
        movb %dl, expect_grad(%edi)
        decl %edi /* --i */

        // while(i > 16)
        cmpl $16, %edi
        jne _expect_grad_year_loop
    
    //Print expected grad year
    movl $4, %eax
    movl $1, %ebx
    movl $expect_grad, %ecx
    movl $21, %edx
    int $0x80
    jmp _end

    _print_expect_join:
        movl -4(%rsp), %eax
        addl $18, %eax /* eax = joinYear = birthYear + 18 */ 
        movl $25, %edi /* i = 25 */
        _expect_join_loop:
            //Convert joinYear to ASCII and add to output string
            xorl %edx, %edx
            divl %esi
            addb $'0', %dl
            movb %dl, expect_join(%edi)
            decl %edi

            cmpl $21, %edi
            jne _expect_join_loop
            
        //Print 
        movl $4, %eax
        movl $1, %ebx
        movl $expect_join, %ecx
        movl $26, %edx
        int $0x80
        jmp _end

    _print_already_grad:
        movl -4(%rsp), %eax
        addl $22, %eax /* eax = graduatedYear = birthYear + 22 */
        movl $15, %edi
        _already_grad_year_loop:
            //Convert graduatedYear to ASCII and add to output string
            xorl %edx, %edx
            divl %esi
            addb $'0', %dl
            movb %dl, already_grad(%edi)
            decl %edi

            cmpl $11, %edi
            jne _already_grad_year_loop

        //Print
        movl $4, %eax
        movl $1, %ebx
        movl $already_grad, %ecx
        movl $16, %edx
        int $0x80

_end:
    
    movq %rbp, %rsp /* Clean the space previously allocated for int variables */
    //Exit
    xorl %ebx, %ebx
    movl $1, %eax
    int $0x80
