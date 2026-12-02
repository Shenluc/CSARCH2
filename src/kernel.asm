section .text
global dot_asm

dot_asm:
    xorpd xmm0, xmm0
    xor rax, rax
    test rdi, rdi
    jz .done

L1:
    movsd xmm1, [rsi + rax * 8]
    movsd xmm2, [rdx + rax * 8]
    mulsd xmm1, xmm2
    addsd xmm0, xmm1
    inc rax
    dec rdi
    jnz L1

done:
    movsd [rcx], xmm0
    ret
