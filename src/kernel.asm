section .data
var dq 0.0
section .text
global main

;I haven't tested actually sending this to C.
;The Other version doesn't compile, this one SHOULD Call main to initialize the important stuff, and then run the loop for Dot Product. 

main:
    mov rax,0
    movsd xmm0, [var]

L1:
    cmp rcx, 0
    jz done

move:
    movsd xmm1, [rdx + rax*8]
    movsd xmm2, [r8 + rax*8]
    inc rax 
    
Calc: 
    mulsd xmm1, xmm2
    addsd xmm0, xmm1
    dec rcx
    jmp L1
    
done:
    ret
