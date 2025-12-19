; Name: Deepak Kumar Routray
; Roll No:  45

.386
.model flat
.stack 4096

.data
    num1    dd 20
    num2    dd 5

    resAdd  dd ?
    resSub  dd ?
    resMul  dd ?
    resDiv  dd ?

.code
main proc

    ; ---------- Addition ----------
    mov eax, num1
    add eax, num2
    mov resAdd, eax

    ; ---------- Subtraction ----------
    mov eax, num1
    sub eax, num2
    mov resSub, eax

    ; ---------- Multiplication ----------
    mov eax, num1
    imul eax, num2
    mov resMul, eax

    ; ---------- Division ----------
    mov eax, num1
    cdq                 ; extend EAX into EDX:EAX
    mov ebx, num2
    idiv ebx
    mov resDiv, eax     ; quotient stored

    ret
main endp

end main
