; Name: Deepak Kumar Routray
; Roll No:  45

.386
.model flat
.stack 4096

.data
    x       dd 2        ; base
    n       dd 5        ; exponent
    result  dd ?

.code

power PROC
    mov eax, 1          ; result = 1
    mov ecx, n          ; loop counter

L1:
    cmp ecx, 0
    je DONE
    imul eax, x
    dec ecx
    jmp L1

DONE:
    mov result, eax
    ret
power ENDP

main PROC
    call power
    ret
main ENDP

END main
