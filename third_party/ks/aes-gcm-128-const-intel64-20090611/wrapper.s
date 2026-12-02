	.file	"wrapper.c"
	.text
	.p2align 4,,15
.globl ECRYPT_init
	.type	ECRYPT_init, @function
ECRYPT_init:
.LFB529:
	rep
	ret
.LFE529:
	.size	ECRYPT_init, .-ECRYPT_init
	.p2align 4,,15
.globl ECRYPT_AE_finalize
	.type	ECRYPT_AE_finalize, @function
ECRYPT_AE_finalize:
.LFB533:
	leaq	1408(%rdi), %rax
	movq	%rbx, -24(%rsp)
.LCFI0:
	movq	%r12, -16(%rsp)
.LCFI1:
	movq	%r13, -8(%rsp)
.LCFI2:
	subq	$40, %rsp
.LCFI3:
	movq	%rdi, %r12
	movq	$0, (%rsp)
	movq	$0, 8(%rsp)
	movq	%rsi, %r13
	movq	%rsp, %rcx
	movq	%rsp, %rdx
	movq	%rdi, %rsi
	movb	$0, 12(%rax)
	movb	$0, 13(%rax)
	movl	$16, %r8d
	movb	$0, 14(%rax)
	movb	$1, 15(%rax)
	xorl	%edi, %edi
	call	process_bytes
	movq	%rsp, %rdx
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	finalmul
	movq	16(%rsp), %rbx
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	addq	$40, %rsp
	ret
.LFE533:
	.size	ECRYPT_AE_finalize, .-ECRYPT_AE_finalize
	.p2align 4,,15
.globl ECRYPT_AE_process_bytes
	.type	ECRYPT_AE_process_bytes, @function
ECRYPT_AE_process_bytes:
.LFB532:
	movq	%rbx, -32(%rsp)
.LCFI4:
	movq	%rbp, -24(%rsp)
.LCFI5:
	movl	%r8d, %ebx
	movq	%r12, -16(%rsp)
.LCFI6:
	movq	%r13, -8(%rsp)
.LCFI7:
	subq	$40, %rsp
.LCFI8:
	testl	%edi, %edi
	movq	%rsi, %r13
	movq	%rdx, %rbp
	movq	%rcx, %r12
	je	.L9
	movl	%r8d, %edx
	movq	%rbp, %rsi
	movq	%r13, %rdi
	call	authenticate
	movl	%ebx, %r8d
	movq	%r12, %rcx
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	8(%rsp), %rbx
	movq	16(%rsp), %rbp
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	xorl	%edi, %edi
	addq	$40, %rsp
	jmp	process_bytes
	.p2align 4,,10
	.p2align 3
.L9:
	call	process_bytes
	movl	%ebx, %edx
	movq	%r12, %rsi
	movq	%r13, %rdi
	movq	8(%rsp), %rbx
	movq	16(%rsp), %rbp
	movq	24(%rsp), %r12
	movq	32(%rsp), %r13
	addq	$40, %rsp
	jmp	authenticate
.LFE532:
	.size	ECRYPT_AE_process_bytes, .-ECRYPT_AE_process_bytes
	.p2align 4,,15
.globl ECRYPT_AE_keysetup
	.type	ECRYPT_AE_keysetup, @function
ECRYPT_AE_keysetup:
.LFB531:
	pushq	%r12
.LCFI9:
	movl	$12, %ecx
	movl	$16, %edx
	pushq	%rbx
.LCFI10:
	movq	%rdi, %rbx
	subq	$24, %rsp
.LCFI11:
	movq	$0, (%rsp)
	movq	$0, 8(%rsp)
	movq	$0, 1408(%rdi)
	movq	$0, 1416(%rdi)
	call	ECRYPT_keysetup
	movq	%rsp, %rcx
	movq	%rsp, %rdx
	movq	%rbx, %rsi
	movl	$16, %r8d
	xorl	%edi, %edi
	call	process_bytes
	movq	%rsp, %rsi
	movq	%rbx, %rdi
	call	tablesetup
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	ret
.LFE531:
	.size	ECRYPT_AE_keysetup, .-ECRYPT_AE_keysetup
	.p2align 4,,15
.globl ECRYPT_AE_ivsetup
	.type	ECRYPT_AE_ivsetup, @function
ECRYPT_AE_ivsetup:
.LFB530:
	movq	(%rsi), %rax
	leaq	1408(%rdi), %rdx
	movq	%rax, 1408(%rdi)
	movl	8(%rsi), %eax
	movb	$0, 12(%rdx)
	movb	$0, 13(%rdx)
	movb	$0, 14(%rdx)
	movb	$2, 15(%rdx)
	movl	%eax, 8(%rdx)
	movq	$0, 1424(%rdi)
	movq	$0, 1432(%rdi)
	movq	$0, 1440(%rdi)
	ret
.LFE530:
	.size	ECRYPT_AE_ivsetup, .-ECRYPT_AE_ivsetup
	.section	.eh_frame,"a",@progbits
.Lframe1:
	.long	.LECIE1-.LSCIE1
.LSCIE1:
	.long	0x0
	.byte	0x1
	.string	"zR"
	.uleb128 0x1
	.sleb128 -8
	.byte	0x10
	.uleb128 0x1
	.byte	0x3
	.byte	0xc
	.uleb128 0x7
	.uleb128 0x8
	.byte	0x90
	.uleb128 0x1
	.align 8
.LECIE1:
.LSFDE1:
	.long	.LEFDE1-.LASFDE1
.LASFDE1:
	.long	.LASFDE1-.Lframe1
	.long	.LFB529
	.long	.LFE529-.LFB529
	.uleb128 0x0
	.align 8
.LEFDE1:
.LSFDE3:
	.long	.LEFDE3-.LASFDE3
.LASFDE3:
	.long	.LASFDE3-.Lframe1
	.long	.LFB533
	.long	.LFE533-.LFB533
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI3-.LFB533
	.byte	0xe
	.uleb128 0x30
	.byte	0x8d
	.uleb128 0x2
	.byte	0x8c
	.uleb128 0x3
	.byte	0x83
	.uleb128 0x4
	.align 8
.LEFDE3:
.LSFDE5:
	.long	.LEFDE5-.LASFDE5
.LASFDE5:
	.long	.LASFDE5-.Lframe1
	.long	.LFB532
	.long	.LFE532-.LFB532
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI5-.LFB532
	.byte	0x86
	.uleb128 0x4
	.byte	0x83
	.uleb128 0x5
	.byte	0x4
	.long	.LCFI8-.LCFI5
	.byte	0xe
	.uleb128 0x30
	.byte	0x8d
	.uleb128 0x2
	.byte	0x8c
	.uleb128 0x3
	.align 8
.LEFDE5:
.LSFDE7:
	.long	.LEFDE7-.LASFDE7
.LASFDE7:
	.long	.LASFDE7-.Lframe1
	.long	.LFB531
	.long	.LFE531-.LFB531
	.uleb128 0x0
	.byte	0x4
	.long	.LCFI9-.LFB531
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.long	.LCFI10-.LCFI9
	.byte	0xe
	.uleb128 0x18
	.byte	0x83
	.uleb128 0x3
	.byte	0x8c
	.uleb128 0x2
	.byte	0x4
	.long	.LCFI11-.LCFI10
	.byte	0xe
	.uleb128 0x30
	.align 8
.LEFDE7:
.LSFDE9:
	.long	.LEFDE9-.LASFDE9
.LASFDE9:
	.long	.LASFDE9-.Lframe1
	.long	.LFB530
	.long	.LFE530-.LFB530
	.uleb128 0x0
	.align 8
.LEFDE9:
	.ident	"GCC: (Debian 4.3.2-1.1) 4.3.2"
	.section	.note.GNU-stack,"",@progbits
