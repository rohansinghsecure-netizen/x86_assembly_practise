; 2.  Write a program that receives a number x as input, and outputs to the
;     console the following values: x+1, x^2 , x^3, one after another.


format PE console

entry start

include 'win32a.inc'

section '.text' readable executable

start:
    call read_hex; Read input number into EAX
    mov ebx,eax; Store input in EBX for later use


    ; Calculate x+1
    inc eax; Increment EAX to get x+1
    call print_eax; Print x+1

    ;The first part is solved now
    ;Now let's calculate x^2

    mov eax,ebx; Move original input back to EAX
    imul eax,eax; EAX now contains x^2
    call print_eax; Print x^2

    ;Now let's calculate x^3
    imul eax,ebx; EAX now contains x^3
    call print_eax; Print x^3

;Exit the process
push 0
call [ExitProcess]
include 'training.inc'
