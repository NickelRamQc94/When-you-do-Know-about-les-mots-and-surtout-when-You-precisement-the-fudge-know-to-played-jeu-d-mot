# Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
#   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
#   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
#   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
#   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
#   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
# Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
# l'audit complet des 9 noeuds est cold_logic_nodes.py.
# BioAssembly — validation falsifiable du catalogue des plateformes de Nickel.
# x86-64 GAS, sans libc : syscalls Linux directs (open/read/write/exit).
# Assemblage : as -o nickel_links_bioassembly.o nickel_links_bioassembly.s
#              ld -o nickel_links_bioassembly nickel_links_bioassembly.o
# Usage      : ./nickel_links_bioassembly [chemin/nickel-links.tsv]
# Défaut     : ../nickel-links.tsv (lancer depuis bio-scripts/).
# Mêmes assertions que le kit : total 229, comptes par catégorie,
# profil 23 / ressource 206, aucun doublon d'URL (comparaison insensible
# à la casse, slash final ignoré), préfixe https://, occurrences entières,
# 11 entrées sans provenance. Verdict PASS/FAIL, exit 0/1.

    .section .rodata
default_path: .asciz "../nickel-links.tsv"
msg_title:    .asciz "BioAssembly: "
msg_nl:       .asciz "\n"
msg_total:    .asciz "  total="
msg_exp229:   .asciz " (attendu 229)\n"
msg_colon:    .asciz ": "
msg_exp_open: .asciz " (attendu "
msg_exp_close:.asciz ")\n"
msg_two_sp:   .asciz "  "
msg_types:    .asciz "  profil="
msg_ress:     .asciz " ressource="
msg_zero:     .asciz "\n  sans provenance="
msg_exp11:    .asciz " (attendu 11)\n"
msg_pass:     .asciz "VERDICT: PASS\n"
msg_fail:     .asciz "VERDICT: FAIL\n"
msg_unread:   .asciz "FAIL: catalogue illisible\nVERDICT: FAIL\n"
str_profil:   .asciz "profil"
str_ressource:.asciz "ressource"
str_https:    .ascii "https://"

cat0: .asciz "GitHub"
cat1: .asciz "Hugging Face"
cat2: .asciz "Medium"
cat3: .asciz "YouTube"
cat4: .asciz "Suno"
cat5: .asciz "Google Drive/Docs/Colab"
cat6: .asciz "R\303\251seaux sociaux"
cat7: .asciz "Ressources secondaires"
cat_ptrs: .quad cat0, cat1, cat2, cat3, cat4, cat5, cat6, cat7
cat_expected: .quad 55, 18, 25, 18, 6, 67, 15, 25

    .section .bss
    .align 8
buffer:    .skip 262144
url_ptrs:  .skip 512*8
url_lens:  .skip 512*8
cat_counts:.skip 8*8
total:     .skip 8
n_profil:  .skip 8
n_ress:    .skip 8
n_zero:    .skip 8
failures:  .skip 8
fields:    .skip 6*16          # 6 champs : ptr, len

    .text
    .globl _start

# print_cstr(rsi = ptr) — préserve rbx, r12-r15
print_cstr:
    xor %rdx, %rdx
1:  cmpb $0, (%rsi,%rdx)
    je 2f
    inc %rdx
    jmp 1b
2:  mov $1, %rax
    mov $1, %rdi
    syscall
    ret

# print_num(rax = valeur)
print_num:
    sub $32, %rsp
    lea 31(%rsp), %rsi
    movb $0, (%rsi)
    mov $10, %rcx
1:  xor %rdx, %rdx
    div %rcx
    add $'0', %dl
    dec %rsi
    mov %dl, (%rsi)
    test %rax, %rax
    jnz 1b
    call print_cstr
    add $32, %rsp
    ret

# field_eq(rdi=ptr, rsi=len, rdx=cstr) -> eax 1/0
field_eq:
    xor %rcx, %rcx
1:  cmp %rsi, %rcx
    jae 2f
    movzbq (%rdi,%rcx), %rax
    cmpb %al, (%rdx,%rcx)
    jne 3f
    inc %rcx
    jmp 1b
2:  cmpb $0, (%rdx,%rcx)
    jne 3f
    mov $1, %eax
    ret
3:  xor %eax, %eax
    ret

# ci_eq(rdi=ptr1, rsi=len1, rdx=ptr2, rcx=len2) -> eax 1/0 (insensible casse)
ci_eq:
    cmp %rsi, %rcx
    jne 3f
    xor %r8, %r8
1:  cmp %rsi, %r8
    jae 2f
    movzbq (%rdi,%r8), %rax
    movzbq (%rdx,%r8), %r9
    cmp $'A', %rax
    jb 4f
    cmp $'Z', %rax
    ja 4f
    add $32, %rax
4:  cmp $'A', %r9
    jb 5f
    cmp $'Z', %r9
    ja 5f
    add $32, %r9
5:  cmp %r9, %rax
    jne 3f
    inc %r8
    jmp 1b
2:  mov $1, %eax
    ret
3:  xor %eax, %eax
    ret

_start:
    mov (%rsp), %rax           # argc
    lea default_path(%rip), %rdi
    cmp $2, %rax
    jb 1f
    mov 16(%rsp), %rdi         # argv[1]
1:  mov %rdi, %rbx             # chemin (pour l'affichage)
    mov $2, %rax               # open
    xor %rsi, %rsi            # O_RDONLY
    xor %rdx, %rdx
    syscall
    test %rax, %rax
    js unreadable
    mov %rax, %rdi
    lea buffer(%rip), %rsi
    mov $262144, %rdx
    xor %rax, %rax             # read
    syscall
    test %rax, %rax
    js unreadable
    lea buffer(%rip), %r12     # curseur
    lea (%r12,%rax), %r13      # fin

    # sauter l'en-tête
skip_header:
    cmp %r13, %r12
    jae parse_done
    cmpb $'\n', (%r12)
    je header_done
    inc %r12
    jmp skip_header
header_done:
    inc %r12

line_loop:
    cmp %r13, %r12
    jae parse_done
    cmpb $'\n', (%r12)         # ligne vide : sauter
    jne line_start
    inc %r12
    jmp line_loop
line_start:
    mov %r12, %r14             # début de ligne
    mov %r12, %r15
find_eol:
    cmp %r13, %r15
    jae eol_found
    cmpb $'\n', (%r15)
    je eol_found
    inc %r15
    jmp find_eol
eol_found:                     # r15 = fin de ligne (exclue), \r retiré
    cmp %r14, %r15
    je next_line
    cmpb $'\r', -1(%r15)
    jne split_fields
    dec %r15
split_fields:
    lea fields(%rip), %r8
    mov %r14, (%r8)            # champ 0 ptr
    xor %rcx, %rcx             # index champ courant
    mov %r14, %rax             # curseur scan
scan:
    cmp %r15, %rax
    jae scan_done
    cmpb $'\t', (%rax)
    jne scan_next
    mov %rax, %rdx
    sub (%r8,%rcx,8), %rdx     # len = tab - ptr (rcx pair : ptr à rcx*8)
    # fields layout : [ptr0,len0,ptr1,len1,...] -> offset champ i = i*16
    jmp store_len
store_len:
    # rcx = 2*i ; len à offset rcx*8+8
    mov %rdx, 8(%r8,%rcx,8)
    add $2, %rcx
    cmp $12, %rcx
    jae scan_done              # plus de 6 champs : tronquer le scan
    lea 1(%rax), %rdx
    mov %rdx, (%r8,%rcx,8)
scan_next:
    inc %rax
    jmp scan
scan_done:
    mov %r15, %rdx
    sub (%r8,%rcx,8), %rdx
    mov %rdx, 8(%r8,%rcx,8)
    cmp $10, %rcx              # il faut 6 champs (rcx final = 10)
    jne bad_line
    incq total(%rip)

    # catégorie (champ 0)
    xor %rbx, %rbx             # i catégorie (rbx réutilisé, chemin perdu : ok)
cat_loop:
    cmp $8, %rbx
    jae cat_unknown
    lea fields(%rip), %r8
    mov (%r8), %rdi
    mov 8(%r8), %rsi
    lea cat_ptrs(%rip), %rax
    mov (%rax,%rbx,8), %rdx
    call field_eq
    test %eax, %eax
    jnz cat_found
    inc %rbx
    jmp cat_loop
cat_found:
    lea cat_counts(%rip), %rax
    incq (%rax,%rbx,8)
    jmp check_type
cat_unknown:
    incq failures(%rip)
check_type:
    lea fields(%rip), %r8
    mov 48(%r8), %rdi          # champ 3 ptr
    mov 56(%r8), %rsi
    lea str_profil(%rip), %rdx
    call field_eq
    test %eax, %eax
    jz type_ress
    incq n_profil(%rip)
    jmp check_url
type_ress:
    lea fields(%rip), %r8
    mov 48(%r8), %rdi
    mov 56(%r8), %rsi
    lea str_ressource(%rip), %rdx
    call field_eq
    test %eax, %eax
    jz type_bad
    incq n_ress(%rip)
    jmp check_url
type_bad:
    incq failures(%rip)
check_url:
    lea fields(%rip), %r8
    mov 32(%r8), %rdi          # champ 2 ptr (URL)
    mov 40(%r8), %rsi
    cmp $8, %rsi
    jb url_bad
    mov $8, %rsi
    lea str_https(%rip), %rdx
    mov $8, %rcx
    call ci_eq
    test %eax, %eax
    jnz url_ok
url_bad:
    incq failures(%rip)
url_ok:
    # stocker URL (slash final ignoré) pour détection de doublons
    lea fields(%rip), %r8
    mov 32(%r8), %rax
    mov 40(%r8), %rdx
    test %rdx, %rdx
    jz url_stored
    cmpb $'/', -1(%rax,%rdx)
    jne url_store
    dec %rdx
url_store:
    mov total(%rip), %rcx
    dec %rcx
    cmp $512, %rcx
    jae url_stored
    lea url_ptrs(%rip), %r9
    mov %rax, (%r9,%rcx,8)
    lea url_lens(%rip), %r9
    mov %rdx, (%r9,%rcx,8)
url_stored:
    # occurrences (champ 4) : entier ; 0 + sources vides = sans provenance
    lea fields(%rip), %r8
    mov 64(%r8), %rax
    mov 72(%r8), %rdx
    test %rdx, %rdx
    jz occ_bad
    xor %rcx, %rcx
    xor %r9, %r9               # valeur
occ_loop:
    cmp %rdx, %rcx
    jae occ_done
    movzbq (%rax,%rcx), %r10
    cmp $'0', %r10
    jb occ_bad
    cmp $'9', %r10
    ja occ_bad
    imul $10, %r9
    lea -48(%r9,%r10), %r9
    inc %rcx
    jmp occ_loop
occ_bad:
    incq failures(%rip)
    jmp next_line
occ_done:
    test %r9, %r9
    jnz next_line
    lea fields(%rip), %r8
    cmpq $0, 88(%r8)           # champ 5 len (sources)
    jne next_line
    incq n_zero(%rip)
    jmp next_line
bad_line:
    incq failures(%rip)
next_line:
    lea 1(%r15), %r12
    jmp line_loop

parse_done:
    # doublons d'URL : comparaison deux à deux
    xor %rbx, %rbx             # i
dup_outer:
    cmp total(%rip), %rbx
    jae dup_done
    lea 1(%rbx), %r14          # j
dup_inner:
    cmp total(%rip), %r14
    jae dup_next
    lea url_ptrs(%rip), %rax
    mov (%rax,%rbx,8), %rdi
    lea url_lens(%rip), %rax
    mov (%rax,%rbx,8), %rsi
    lea url_ptrs(%rip), %rax
    mov (%rax,%r14,8), %rdx
    lea url_lens(%rip), %rax
    mov (%rax,%r14,8), %rcx
    call ci_eq
    test %eax, %eax
    jz dup_cont
    incq failures(%rip)
dup_cont:
    inc %r14
    jmp dup_inner
dup_next:
    inc %rbx
    jmp dup_outer
dup_done:
    # assertions globales
    cmpq $229, total(%rip)
    je 1f
    incq failures(%rip)
1:  cmpq $23, n_profil(%rip)
    je 2f
    incq failures(%rip)
2:  cmpq $206, n_ress(%rip)
    je 3f
    incq failures(%rip)
3:  cmpq $11, n_zero(%rip)
    je 4f
    incq failures(%rip)
4:  xor %rbx, %rbx
cat_assert:
    cmp $8, %rbx
    jae print_report
    lea cat_counts(%rip), %rax
    mov (%rax,%rbx,8), %rax
    lea cat_expected(%rip), %rdx
    cmp (%rdx,%rbx,8), %rax
    je 5f
    incq failures(%rip)
5:  inc %rbx
    jmp cat_assert

print_report:
    lea msg_title(%rip), %rsi
    call print_cstr
    lea msg_nl(%rip), %rsi
    call print_cstr
    lea msg_total(%rip), %rsi
    call print_cstr
    mov total(%rip), %rax
    call print_num
    lea msg_exp229(%rip), %rsi
    call print_cstr
    xor %rbx, %rbx
print_cats:
    cmp $8, %rbx
    jae print_types
    lea msg_two_sp(%rip), %rsi
    call print_cstr
    lea cat_ptrs(%rip), %rax
    mov (%rax,%rbx,8), %rsi
    call print_cstr
    lea msg_colon(%rip), %rsi
    call print_cstr
    lea cat_counts(%rip), %rax
    mov (%rax,%rbx,8), %rax
    call print_num
    lea msg_exp_open(%rip), %rsi
    call print_cstr
    lea cat_expected(%rip), %rax
    mov (%rax,%rbx,8), %rax
    call print_num
    lea msg_exp_close(%rip), %rsi
    call print_cstr
    inc %rbx
    jmp print_cats
print_types:
    lea msg_types(%rip), %rsi
    call print_cstr
    mov n_profil(%rip), %rax
    call print_num
    lea msg_ress(%rip), %rsi
    call print_cstr
    mov n_ress(%rip), %rax
    call print_num
    lea msg_zero(%rip), %rsi
    call print_cstr
    mov n_zero(%rip), %rax
    call print_num
    lea msg_exp11(%rip), %rsi
    call print_cstr
    cmpq $0, failures(%rip)
    jne verdict_fail
    lea msg_pass(%rip), %rsi
    call print_cstr
    xor %rdi, %rdi
    jmp do_exit
verdict_fail:
    lea msg_fail(%rip), %rsi
    call print_cstr
    mov $1, %rdi
do_exit:
    mov $60, %rax
    syscall

unreadable:
    lea msg_unread(%rip), %rsi
    call print_cstr
    mov $1, %rdi
    mov $60, %rax
    syscall
