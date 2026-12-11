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
	ldr	r4, .L16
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
	ldr	r4, .L16+4
	add	r7, sp, #104
.L3:
	ldr	r3, .L16+8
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
	bne	.L3
	mov	r3, #123
	mov	r10, #0
	ldr	fp, .L16+12
	add	r2, sp, #104
.L5:
	ldr	r1, .L16+16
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
	stmib	sp, {r7, r8}
	str	fp, [sp, #20]
	add	r9, fp, #188
	mov	r4, #256
	mov	r8, r3
	mov	fp, r0
	add	r5, r3, #4
	str	r10, [sp, #12]
	str	r2, [sp, #16]
	and	r5, r5, #255
.L4:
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
	strb	r5, [sp, #100]
	ldmia	r10!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	ldmia	r10!, {r0, r1, r2, r3}
	cmp	r4, #0
	stmia	r7!, {r0, r1, r2, r3}
	addlt	r4, r4, #3
	ldm	lr, {r0, r1, r2, r3}
	asr	r4, r4, #2
	stm	ip, {r0, r1, r2, r3}
	mov	r0, fp
	mov	r1, r4
	ldr	r3, .L16+20
	mov	lr, pc
	bx	r3
	sub	r5, r5, #1
	and	r5, r5, #255
	cmp	r8, r5
	mov	fp, r1
	str	r0, [r9, #4]!
	add	r6, r6, #48
	bne	.L4
	ldr	r10, [sp, #12]
	add	r2, sp, #16
	ldm	r2, {r2, fp}
	add	r10, r10, #1
	sub	r3, r8, #4
	cmp	r10, #25
	add	fp, fp, #208
	and	r3, r3, #255
	bne	.L5
	ldr	r6, .L16+8
	mov	lr, pc
	bx	r6
	ldr	r5, .L16+24
	smull	r3, r2, r5, r0
	asr	r3, r0, #31
	rsb	r3, r3, r2, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r4, .L16+28
	add	r3, r3, r3, lsl #2
	sub	r3, r0, r3
	str	r3, [r4]
	str	r3, [r4, #4]
	mov	lr, pc
	bx	r6
	smull	r3, r2, r5, r0
	asr	r3, r0, #31
	rsb	r3, r3, r2, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r2, [r4, #4]
	add	r3, r3, r3, lsl #2
	sub	r3, r0, r3
	cmp	r2, r3
	str	r3, [r4]
	bne	.L1
.L7:
	ldr	r3, .L16+8
	mov	lr, pc
	bx	r3
	smull	r3, r1, r5, r0
	asr	r3, r0, #31
	rsb	r3, r3, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r2, [r4, #4]
	add	r3, r3, r3, lsl #2
	sub	r3, r0, r3
	cmp	r3, r2
	str	r3, [r4]
	beq	.L7
.L1:
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L17:
	.align	2
.L16:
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
	.global	drawHouses
	.syntax unified
	.arm
	.type	drawHouses, %function
drawHouses:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, #512
	ldr	r4, .L27
	ldr	r2, .L27+4
	ldr	r3, .L27+8
	add	r5, r4, #5184
	sub	sp, sp, #12
	add	r5, r5, #16
	str	r0, [sp]
	ldr	r6, [r2]
	ldr	r9, [r3]
	ldr	r7, .L27+12
	ldr	r10, .L27+16
	str	r5, [sp, #4]
.L19:
	mov	r3, r4
	mov	r1, #48
	add	ip, r4, #192
.L23:
	ldr	r2, [r3]
	ldr	lr, [r3, #16]
	ldrb	r0, [r3, #44]	@ zero_extendqisi2
	add	lr, r2, lr
	cmp	lr, r6
	lsl	fp, r0, #3
	blt	.L20
	ldr	lr, [r3, #4]
	ldr	r5, [r3, #20]
	add	r5, lr, r5
	cmp	r5, r9
	sub	r2, r2, r6
	blt	.L20
	lsl	r2, r2, #23
	lsr	r2, r2, #23
	orr	fp, r2, r10
	ldr	r2, [ip]
	sub	lr, lr, r9
	lsl	r5, r0, #3
	and	lr, lr, #255
	add	r2, r1, r2
	strh	lr, [r7, r5]	@ movhi
	lsl	r2, r2, #2
	ldr	lr, [sp]
	and	r2, r2, #1020
	add	r0, r7, r0, lsl #3
	orr	r2, r2, lr, lsl #12
	strh	fp, [r0, #2]	@ movhi
	strh	r2, [r0, #4]	@ movhi
.L22:
	add	r1, r1, #32
	cmp	r1, #176
	add	r3, r3, #48
	add	ip, ip, #4
	bne	.L23
	ldr	r3, [sp, #4]
	add	r4, r4, #208
	cmp	r3, r4
	bne	.L19
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L20:
	strh	r8, [r7, fp]	@ movhi
	b	.L22
.L28:
	.align	2
.L27:
	.word	houses
	.word	hOff
	.word	vOff
	.word	shadowOAM
	.word	-32768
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
	ldr	r4, .L34
	ldr	r3, [r4]
	ldr	r6, .L34+4
	str	r3, [r4, #4]
	mov	lr, pc
	bx	r6
	ldr	r5, .L34+8
	smull	r3, r2, r5, r0
	asr	r3, r0, #31
	rsb	r3, r3, r2, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r2, [r4, #4]
	add	r3, r3, r3, lsl #2
	sub	r3, r0, r3
	cmp	r3, r2
	str	r3, [r4]
	bne	.L29
.L31:
	mov	lr, pc
	bx	r6
	smull	r3, r1, r5, r0
	asr	r3, r0, #31
	rsb	r3, r3, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r2, [r4, #4]
	add	r3, r3, r3, lsl #2
	sub	r3, r0, r3
	cmp	r3, r2
	str	r3, [r4]
	beq	.L31
.L29:
	pop	{r4, r5, r6, lr}
	bx	lr
.L35:
	.align	2
.L34:
	.word	.LANCHOR0
	.word	rand
	.word	1374389535
	.size	chooseCorrectHouse, .-chooseCorrectHouse
	.align	2
	.global	drawCorrectHouse
	.syntax unified
	.arm
	.type	drawCorrectHouse, %function
drawCorrectHouse:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L40
	mov	r1, #0
	mov	ip, r4
	ldr	r3, .L40+4
	ldr	r3, [r3]
	ldr	lr, .L40+8
	add	r2, r3, r3, lsl #1
	add	r3, r3, r2, lsl #2
	ldr	r6, .L40+12
	add	lr, lr, r3, lsl #4
	lsl	r5, r0, #28
.L37:
	lsl	r3, r1, #5
	ldr	r8, [lr, #4]!
	bic	r2, r1, #1
	add	r3, r3, #48
	and	r7, r1, #1
	add	r2, r2, r1, asr #1
	add	r3, r3, r8
	add	r7, r7, r7, lsl #1
	lsl	r2, r2, #3
	lsl	r3, r3, #2
	lsl	r7, r7, #3
	add	r2, r2, #192
	and	r3, r3, #1020
	add	r1, r1, #1
	add	r7, r7, #112
	orr	r2, r2, r6
	orr	r3, r3, r5, lsr #16
	cmp	r1, #4
	strh	r7, [ip, #152]	@ movhi
	strh	r2, [ip, #154]	@ movhi
	strh	r3, [ip, #156]	@ movhi
	sub	ip, ip, #8
	bne	.L37
	mov	r3, #112
	ldr	r2, .L40+16
	lsl	r0, r0, #12
	orr	r0, r0, #704
	strh	r2, [r4, #122]	@ movhi
	strh	r0, [r4, #124]	@ movhi
	strh	r3, [r4, #120]	@ movhi
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L41:
	.align	2
.L40:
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
	.type	correctHouse, %object
	.size	correctHouse, 4
correctHouse:
	.space	4
	.type	oldCorrectHouse, %object
	.size	oldCorrectHouse, 4
oldCorrectHouse:
	.space	4
	.type	houses, %object
	.size	houses, 5200
houses:
	.space	5200
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
