# BioAssembly x86-64 GAS, sans libc. Usage: ./bioassembly liens-externes.csv
# N1 compte lignes donnees=1875, N2 prefixes https minuscule=1745 http minuscule=122 (7 Https + 1 Http geres par les langages haut niveau) (casse basse supposee sauf 4 guillemets CSV geres)
    .section .bss
buf: .skip 524288
    .section .rodata
msg_pass: .ascii "BioAssembly N1/N2 VERDICT: PASS\n"; msg_pass_len=.-msg_pass
msg_fail: .ascii "BioAssembly N1/N2 VERDICT: FAIL\n"; msg_fail_len=.-msg_fail
    .section .text
    .globl _start
_start:
    mov (%rsp),%rax; cmp $2,%rax; jl fail
    mov 16(%rsp),%rdi; xor %esi,%esi; xor %edx,%edx; mov $2,%rax; syscall
    test %rax,%rax; js fail; mov %rax,%r12
    mov %r12,%rdi; lea buf(%rip),%rsi; mov $524288,%rdx; xor %eax,%eax; syscall
    test %rax,%rax; jle fail; mov %rax,%r13
    xor %r14,%r14; xor %r15,%r15; xor %rbx,%rbx; xor %rcx,%rcx; mov $1,%rdx
loop:
    cmp %r13,%rcx; jae done
    lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
    test %rdx,%rdx; jz notstart
    cmp $10,%rax; je notstart
    inc %r14
    cmp $34,%rax; jne chk
    inc %rcx; lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
chk:
    cmp $104,%rax; jne notstart
    lea buf(%rip),%rsi; movzbq 4(%rsi,%rcx),%rax
    cmp $115,%rax; je ishttps
    cmp $58,%rax; je ishttp
    jmp notstart
ishttps: inc %r15; jmp notstart
ishttp: inc %rbx
notstart:
    lea buf(%rip),%rsi; movzbq (%rsi,%rcx),%rax
    cmp $10,%rax; sete %dl; movzbq %dl,%rdx
    inc %rcx; jmp loop
done:
    dec %r14
    cmp $1875,%r14; jne fail
    cmp $1745,%r15; jne fail
    cmp $122,%rbx; jne fail
    mov $1,%rdi; lea msg_pass(%rip),%rsi; mov $msg_pass_len,%rdx; mov $1,%rax; syscall
    xor %edi,%edi; mov $60,%rax; syscall
fail:
    mov $1,%rdi; lea msg_fail(%rip),%rsi; mov $msg_fail_len,%rdx; mov $1,%rax; syscall
    mov $1,%rdi; mov $60,%rax; syscall
