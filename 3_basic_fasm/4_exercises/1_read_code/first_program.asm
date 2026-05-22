; Example for a simple FASM console program.

format PE console
entry start

include 'win32a.inc'

; ===============================================
section '.text' code readable executable

start:
    ; Your program begins here:
    inc eax
    inc eax
    dec eax
    dec eax   ; Prints eax as hex back to console.

    ; Exit the process:
    push    0
    call    [ExitProcess]

include 'training.inc'
