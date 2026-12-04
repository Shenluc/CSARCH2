; CALUPIG, Evan Riley L.
; HIMALA, Tyrese Caesar

section .text
global dot_asm

dot_asm:
    xorpd xmm0, xmm0
    xor rax, rax
    test rcx, rcx
    jz end

L1:
    movsd xmm1, [rdx + rax * 8]
    movsd xmm2, [r8 + rax * 8]
    mulsd xmm1, xmm2
    addsd xmm0, xmm1
    inc rax
    dec rcx
    jnz L1

end:
    ; movsd [r9], xmm0  ; Removed this line as value is already in xmm0.
    ret
