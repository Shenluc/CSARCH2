; Adaptive ABI boilerplate: map argument registers based on NASM output format
%ifidn __OUTPUT_FORMAT__, win64
    ; Windows x64 calling convention: rcx=n, rdx=a, r8=b, r9=sdot
    %define ARG_N   rcx
    %define ARG_A   rdx
    %define ARG_B   r8
    %define ARG_OUT r9
%else
    ; System V AMD64 (Linux/macOS): rdi=n, rsi=a, rdx=b, rcx=sdot
    %define ARG_N   rdi
    %define ARG_A   rsi
    %define ARG_B   rdx
    %define ARG_OUT rcx
%endif

section .text
global dot_asm

dot_asm:
    xorpd xmm0, xmm0
    xor rax, rax
    test ARG_N, ARG_N
    jz end

L1:
    movsd xmm1, [ARG_A + rax * 8]
    movsd xmm2, [ARG_B + rax * 8]
    mulsd xmm1, xmm2
    addsd xmm0, xmm1
    inc rax
    dec ARG_N
    jnz L1

end:
    movsd [ARG_OUT], xmm0
    ret
