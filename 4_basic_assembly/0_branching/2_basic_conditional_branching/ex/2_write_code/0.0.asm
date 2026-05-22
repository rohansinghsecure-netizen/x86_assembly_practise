;Write a program that takes the value n as input, and finds the sum of
      ;all the odd numbers between 1 and 2n+1, inclusive.


format PE console
entry start 
include 'win32a.inc'
section '.text' code readable executable

start:
    call read_hex
    mov ecx,eax ; Get the value of n.

    ;Now lets us calcualte the value of 2n+1
    mov eax,ecx ;eax=n
    add eax,eax ;eax = n+n
    add eax,1 ; eax = 2n +1

    ;Let us declare two variables first one would hold the sum of the odd digit numbers and second 
    ;will hold the actual odd numbers
    mov ebx,1 ;The odd numbers start generating from 1
    mov edx,0 ;THis will store the sum

loop1:
    add edx,ebx; Sum= Sum+Odd number
    add ebx,2; This will generate the next odd number, I mean the current odd number +1

    ;Now let uss check wether the current n is less than 2n+1
    cmp ebx,eax ;Check wether ebx is less than eax
    jle loop1 ;If the above is true it will jump else it will continue

    ;Now lets us print the result
    mov eax,edx
    call print_eax

    ;Now lets stop the proghranmn
    push 0
    call [ExitProcess]

include 'training.inc'

