	.cpu arm7tdmi
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"text.c"
	.text
	.align	2
	.global	drawNumberSprites
	.syntax unified
	.arm
	.type	drawNumberSprites, %function
drawNumberSprites:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	fp, sp, #36
	ldr	r5, [fp, #4]
	lsl	r7, r5, #2
	mov	r9, r1
	add	r1, r7, #7
	bic	r1, r1, #7
	sub	sp, sp, r1
	cmp	r5, #0
	mov	r8, r0
	mov	r10, r3
	mov	r4, sp
	mov	r6, r2
	ble	.L2
	mov	r2, r7
	mov	r1, #0
	mov	r0, sp
	ldr	r3, .L14
	mov	lr, pc
	bx	r3
	cmp	r6, #0
	beq	.L4
.L3:
	ldr	r0, .L14+4
	add	r2, r4, r7
.L5:
	smull	ip, r1, r0, r6
	asr	ip, r6, #31
	rsb	ip, ip, r1, asr #2
	add	r1, ip, ip, lsl #2
	sub	r1, r6, r1, lsl #1
	subs	r6, ip, #0
	str	r1, [r2, #-4]!
	bne	.L5
	cmp	r5, #0
	ble	.L1
.L4:
	lsl	r0, r8, #16
	lsr	r0, r0, #16
	ldr	r2, .L14+8
	add	r5, r0, r5, lsl #3
	lsl	r5, r5, #16
	ldr	r7, .L14+12
	ldr	r6, .L14+16
	and	lr, r9, #255
	add	r3, r2, r10, lsl #3
	sub	r4, r4, #4
	lsr	r5, r5, #16
.L8:
	ldr	r2, [r4, #4]!
	add	ip, r0, #8
	and	r1, r0, r7
	lsl	r0, ip, #16
	add	r2, r2, #179
	lsr	r0, r0, #16
	and	r2, r2, r6
	cmp	r0, r5
	strh	lr, [r3]	@ movhi
	strh	r1, [r3, #2]	@ movhi
	strh	r2, [r3, #4]	@ movhi
	add	r3, r3, #8
	bne	.L8
.L1:
	sub	sp, fp, #36
	@ sp needed
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L2:
	cmp	r2, #0
	bne	.L3
	b	.L1
.L15:
	.align	2
.L14:
	.word	memset
	.word	1717986919
	.word	shadowOAM
	.word	511
	.word	1023
	.size	drawNumberSprites, .-drawNumberSprites
	.ident	"GCC: (devkitARM) 15.2.0"
