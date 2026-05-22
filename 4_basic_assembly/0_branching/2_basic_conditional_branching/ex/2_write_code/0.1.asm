;Programm to print the sum of first n natural numbers.

format PE console
entry start
include 'win32a.inc'
section '.text' code readable executable

start:
    call read_hex
    mov ecx,eax

    ;Now let's declare a variable that holds the sum
    mov edx,0
    ;Now let's declare another variable to keep track of the loop
    mov ebx,1

loop1:
    add edx,ebx
    inc ebx
    cmp ebx,ecx
    jle loop1

    mov eax,edx
    call print_eax

    ;Now lets stop the flow of the program
    push 0
    call [ExitProcess]

include 'training.inc'
