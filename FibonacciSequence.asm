; Name: Deepak Kumar Routray
; Roll No:  45

.386
.model flat
.stack 4096

.data
    n       dd 6        ; Fibonacci term to find
    result  dd ?

.code
main PROC

    mov eax, n
    cmp eax, 0
    je FIB_ZERO

    cmp eax, 1
    je FIB_ONE

    ; -------- Iterative Fibonacci --------
    mov eax, 0          ; F(0)
    mov ebx, 1          ; F(1)
    mov ecx, n
    sub ecx, 1          ; loop counter

FIB_LOOP:
    mov edx, eax        ; temp = F(n-2)
    add eax, ebx        ; eax = F(n-1) + F(n-2)
    mov ebx, eax        ; update F(n-1)
    mov eax, edx        ; update F(n-2)
    loop FIB_LOOP

    mov result, ebx
    jmp DONE

FIB_ZERO:
    mov result, 0
    jmp DONE

FIB_ONE:
    mov result, 1

DONE:
    ret
main ENDP

END main
