section .data
    ; Part A - declaring variables
    byte_value    db 0x2A
    word_value    dw 0x1234
    dword_value   dd 0x12345678
    qword_value   dq 0x1122334455667788
    first_number  dq 125
    second_number dq 8
    signed_number dq -37
    MULTIPLIER    equ 3
section .bss
    ; storing loaded values
    saved_byte  resq 1
    saved_word  resq 1
    saved_dword resq 1
    saved_qword resq 1
    
    ; storing calculation results
    addition    resq 1
    subtract    resq 1
    multiply    resq 1
    division_q  resq 1
    division_r  resq 1
    signed_num  resq 1   
section .text
global main
main:
    mov rbp, rsp ; for correct debugging
    ; Part B - load values into 64bit registers
    movzx rax, byte  [byte_value]
    movzx rbx, word  [word_value]
    mov   ecx, dword [dword_value]
    mov   rdx, qword [qword_value]
    
    ; Part B - save loaded values to .bss
    mov [saved_byte], rax
    mov [saved_word], rbx
    mov [saved_dword], rcx
    mov [saved_qword], rdx

    ;Part C - arithmetic operations
    ; 125 + 8 = 133
    mov rax, [first_number]
    add rax, [second_number]
    mov [addition], rax
    
    ; 125 - 8 = 117
    mov rax, [first_number]
    sub rax, [second_number]
    mov [subtract], rax
    
    ; 125 * 8 = 1000
    mov rax, [first_number]
    imul rax, [second_number]
    mov [multiply], rax
    
    ; 125 / 8 = quotient in rax (15), remainder in rdx (5)
    xor rdx, rdx
    mov rax, [first_number]
    div qword [second_number]
    mov [division_q], rax
    mov [division_r], rdx
    
    ; -37 + 8 = -29
    mov rax, [signed_number]
    add rax, [second_number]
    mov [signed_num], rax
    
    xor rax, rax
    ret
