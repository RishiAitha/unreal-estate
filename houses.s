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
	.file	"houses.c"
	.text
	.align	2
	.global	drawHouses
	.syntax unified
	.arm
	.type	drawHouses, %function
drawHouses:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, #512
	ldr	r4, .L11
	ldr	r2, .L11+4
	ldr	r3, .L11+8
	add	lr, r4, #5184
	ldr	r5, [r2]
	ldr	r8, [r3]
	ldr	r6, .L11+12
	add	lr, lr, #16
.L2:
	mov	r3, r4
	mov	r0, #48
	add	r9, r4, #192
.L6:
	ldr	r2, [r3]
	ldr	r1, [r3, #16]
	ldrb	ip, [r3, #44]	@ zero_extendqisi2
	add	r1, r2, r1
	cmp	r1, r5
	lsl	fp, ip, #3
	blt	.L3
	ldr	r1, [r3, #4]
	ldr	r10, [r3, #20]
	add	r10, r1, r10
	cmp	r10, r8
	sub	r2, r2, r5
	blt	.L3
	lsl	r2, r2, #23
	lsr	r2, r2, #23
	mvn	r2, r2, lsl #17
	mvn	r2, r2, lsr #17
	sub	r10, r1, r8
	ldr	r1, [r9]
	add	r1, r0, r1
	lsl	r1, r1, #2
	and	r1, r1, #1020
	add	fp, r6, ip, lsl #3
	and	r10, r10, #255
	lsl	ip, ip, #3
	orr	r1, r1, #4096
	strh	r10, [r6, ip]	@ movhi
	strh	r2, [fp, #2]	@ movhi
	strh	r1, [fp, #4]	@ movhi
.L5:
	add	r0, r0, #32
	cmp	r0, #176
	add	r3, r3, #48
	add	r9, r9, #4
	bne	.L6
	add	r4, r4, #208
	cmp	lr, r4
	bne	.L2
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L3:
	strh	r7, [r6, fp]	@ movhi
	b	.L5
.L12:
	.align	2
.L11:
	.word	houses
	.word	hOff
	.word	vOff
	.word	shadowOAM
	.size	drawHouses, .-drawHouses
	.align	2
	.global	chooseCorrectHouse
	.syntax unified
	.arm
	.type	chooseCorrectHouse, %function
chooseCorrectHouse:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L18
	ldr	r3, [r6, #4]
	ldr	r5, .L18+4
	str	r3, [r6]
	mov	lr, pc
	bx	r5
	ldr	r4, .L18+8
	smull	r3, r2, r4, r0
	asr	r3, r0, #31
	rsb	r3, r3, r2, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r3, lsl #2
	sub	r0, r0, r3
	ldr	r3, [r6]
	sub	r0, r0, #1
	cmp	r0, r3
	str	r0, [r6, #4]
	bne	.L13
.L15:
	mov	lr, pc
	bx	r5
	smull	r3, r1, r4, r0
	asr	r3, r0, #31
	rsb	r3, r3, r1, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r3, lsl #2
	ldr	r2, [r6]
	sub	r0, r0, r3
	sub	r0, r0, #1
	cmp	r0, r2
	str	r0, [r6, #4]
	beq	.L15
.L13:
	pop	{r4, r5, r6, lr}
	bx	lr
.L19:
	.align	2
.L18:
	.word	.LANCHOR0
	.word	rand
	.word	1374389535
	.size	chooseCorrectHouse, .-chooseCorrectHouse
	.align	2
	.global	initializeHouses
	.syntax unified
	.arm
	.type	initializeHouses, %function
initializeHouses:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, #231
	mov	r5, #1
	sub	sp, sp, #212
	ldr	r4, .L31
	mov	r2, #32
	mov	r1, #0
	add	r0, sp, #24
	mov	lr, pc
	bx	r4
	mov	r2, #100
	mov	r1, #0
	add	r0, sp, #108
	mov	lr, pc
	bx	r4
	ldr	r4, .L31+4
	add	r7, sp, #104
.L22:
	ldr	r3, .L31+8
	mov	lr, pc
	bx	r3
	smull	r3, r2, r4, r0
	asr	r3, r0, #31
	add	r2, r2, r0
	rsb	r3, r3, r2, asr #7
	rsb	r3, r3, r3, lsl #8
	sub	r3, r0, r3
	cmp	r3, #0
	movge	r2, r3
	addlt	r2, r3, #31
	add	r1, sp, #208
	asr	r2, r2, #5
	add	r2, r1, r2, lsl #2
	ldr	r1, [r2, #-184]
	and	r0, r3, #31
	lsl	ip, r5, r0
	ands	r0, r1, ip, asr r0
	movne	r3, r6
	add	r6, r6, #1
	orr	r1, r1, ip
	cmp	r6, #256
	str	r1, [r2, #-184]
	str	r3, [r7, #4]!
	bne	.L22
	mov	r3, #123
	mov	r10, #0
	ldr	fp, .L31+12
	add	r2, sp, #104
.L24:
	ldr	r1, .L31+16
	umull	r0, r1, r10, r1
	bic	r7, r1, #3
	add	r7, r7, r1, lsr #2
	lsr	r8, r1, #2
	sub	r7, r10, r7
	add	r8, r8, r8, lsl #1
	add	r7, r7, r7, lsl #1
	ldr	r0, [r2, #4]!
	lsl	r8, r8, #4
	lsl	r7, r7, #4
	add	r8, r8, #24
	add	r7, r7, #24
	mov	r6, fp
	stmib	sp, {r7, r8, r10}
	str	fp, [sp, #20]
	add	r9, fp, #188
	mov	r5, #256
	mov	r8, r3
	mov	fp, r0
	add	r4, r3, #4
	str	r2, [sp, #16]
	and	r4, r4, #255
.L23:
	mov	ip, r6
	ldmia	ip!, {r0, r1, r2, r3}
	add	lr, sp, #56
	mov	r10, lr
	stmia	lr!, {r0, r1, r2, r3}
	ldr	r3, [sp, #4]
	str	r3, [sp, #56]
	ldr	r3, [sp, #8]
	str	r3, [sp, #60]
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	mov	r2, #32
	mov	r3, #32
	mov	r7, r6
	str	r2, [sp, #72]
	str	r3, [sp, #76]
	ldm	ip, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	strb	r4, [sp, #100]
	ldmia	r10!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	ldmia	r10!, {r0, r1, r2, r3}
	cmp	r5, #0
	stmia	r7!, {r0, r1, r2, r3}
	addlt	r5, r5, #3
	ldm	lr, {r0, r1, r2, r3}
	asr	r5, r5, #2
	stm	ip, {r0, r1, r2, r3}
	mov	r0, fp
	mov	r1, r5
	ldr	r3, .L31+20
	mov	lr, pc
	bx	r3
	sub	r4, r4, #1
	and	r4, r4, #255
	cmp	r4, r8
	mov	fp, r1
	str	r0, [r9, #4]!
	add	r6, r6, #48
	bne	.L23
	ldr	r10, [sp, #12]
	add	r2, sp, #16
	ldm	r2, {r2, fp}
	add	r10, r10, #1
	sub	r4, r4, #4
	cmp	r10, #25
	add	fp, fp, #208
	and	r3, r4, #255
	bne	.L24
	ldr	r3, .L31+8
	mov	lr, pc
	bx	r3
	ldr	r2, .L31+24
	smull	r3, r2, r0, r2
	asr	r3, r0, #31
	rsb	r3, r3, r2, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r3, lsl #2
	ldr	r1, .L31+28
	sub	r3, r0, r3
	sub	r3, r3, #1
	str	r3, [r1, #4]
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	chooseCorrectHouse
.L32:
	.align	2
.L31:
	.word	memset
	.word	-2139062143
	.word	rand
	.word	houses
	.word	-858993459
	.word	__aeabi_idivmod
	.word	1374389535
	.word	.LANCHOR0
	.size	initializeHouses, .-initializeHouses
	.align	2
	.global	drawCorrectHouse
	.syntax unified
	.arm
	.type	drawCorrectHouse, %function
drawCorrectHouse:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	lr, .L37
	mov	r1, #0
	mov	r0, lr
	ldr	r3, .L37+4
	ldr	r3, [r3, #4]
	ldr	ip, .L37+8
	add	r2, r3, r3, lsl #1
	add	r3, r3, r2, lsl #2
	ldr	r4, .L37+12
	add	ip, ip, r3, lsl #4
.L34:
	lsl	r3, r1, #5
	ldr	r6, [ip, #4]!
	bic	r2, r1, #1
	add	r3, r3, #48
	and	r5, r1, #1
	add	r2, r2, r1, asr #1
	add	r3, r3, r6
	add	r5, r5, r5, lsl #1
	lsl	r2, r2, #3
	lsl	r3, r3, #2
	lsl	r5, r5, #3
	add	r2, r2, #192
	and	r3, r3, #1020
	add	r1, r1, #1
	add	r5, r5, #112
	orr	r2, r2, r4
	orr	r3, r3, #4096
	cmp	r1, #4
	strh	r5, [r0, #184]	@ movhi
	strh	r2, [r0, #186]	@ movhi
	strh	r3, [r0, #188]	@ movhi
	sub	r0, r0, #8
	bne	.L34
	mov	r2, #112
	mov	r3, #4800
	ldr	r1, .L37+16
	strh	r2, [lr, #152]	@ movhi
	strh	r1, [lr, #154]	@ movhi
	strh	r3, [lr, #156]	@ movhi
	pop	{r4, r5, r6, lr}
	bx	lr
.L38:
	.align	2
.L37:
	.word	shadowOAM
	.word	.LANCHOR0
	.word	houses+188
	.word	-32768
	.word	-16192
	.size	drawCorrectHouse, .-drawCorrectHouse
	.global	oldCorrectHouse
	.global	correctHouse
	.global	houses
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	oldCorrectHouse, %object
	.size	oldCorrectHouse, 4
oldCorrectHouse:
	.space	4
	.type	correctHouse, %object
	.size	correctHouse, 4
correctHouse:
	.space	4
	.type	houses, %object
	.size	houses, 5200
houses:
	.space	5200
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
