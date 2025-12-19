; Name: Deepak Kumar Routray
; Roll No:  45

.386
.model flat
.stack 4096

.data
    str     BYTE "ASSEMBLY", 0
    len     EQU ($ - str - 1)

.code
main PROC

    mov esi, OFFSET str        ; start pointer
    mov edi, OFFSET str
    add edi, len - 1           ; end pointer

REV_LOOP:
    cmp esi, edi
    jge DONE

    mov al, [esi]
    mov bl, [edi]

    mov [esi], bl
    mov [edi], al

    inc esi
    dec edi
    jmp REV_LOOP

DONE:
    ret
main ENDP

END main
