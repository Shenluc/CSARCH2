%include "io64.inc"
section .text
global main

main:
    mov rax,0
    xor xmm0,xmm0
    mulsd xmm1,xmm2
    addsd xmm0,xmm1
    dec rcx
    jnz move
    jz done

move:
    inc rax 
    movsd xmm1[rdx + rax*8]
    movsd xmm2[r8 + rax*8]
    jmp main
    
done:
    ret