; 3.  Write a program that receives two numbers a,b as input, and outputs the
;     remainder of dividing a by b.

format PE console

entry start
include 'win32a.inc'

section '.text' code readable executable

start:
    call read_hex; Read firsst number
    mov esi, eax; Store first number in esi

    call read_hex; Read second number
    mov edi, eax; Store second number in edi

    mov eax, esi; Move first number into eax for division
    cdq           ; Sign-extend EAX into EDX for signed division
    idiv edi; Divide EAX by EDI, quotient in EAX, remainder in EDX
    mov eax, edx; Move remainder into eax for output

    call print_eax; Print the remainder
    ; call print_nl; Print a newline

; Exit the program
    push 0; Exit code
    call [ExitProcess]
include 'training.inc'