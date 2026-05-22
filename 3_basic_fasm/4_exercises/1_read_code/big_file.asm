format PE console
entry start
include 'win32a.inc'

section '.data' data readable writeable

; THIS LINE CREATES 1GB OF REAL ZEROS
bigbuffer db 1073741824 dup (0)

section '.text' code readable executable

start:
    push 0
    call [ExitProcess]