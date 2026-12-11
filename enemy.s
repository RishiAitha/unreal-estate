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
	.file	"enemy.c"
	.text
	.align	2
	.global	initializeEnemies
	.syntax unified
	.arm
	.type	initializeEnemies, %function
initializeEnemies:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subs	r7, r0, #0
	ble	.L1
	mov	fp, #0
	mov	r9, #1
	mov	r8, fp
	ldr	r4, .L14
	ldr	r6, .L14+4
	ldr	r10, .L14+8
.L9:
	ands	r5, fp, #1
	bne	.L3
	mov	lr, pc
	bx	r6
	tst	r0, #1
	beq	.L4
	mov	r3, #256
	strb	r9, [r4, #28]
	str	r3, [r4]
	mov	lr, pc
	bx	r6
	mvn	r2, #0
	smull	r1, r3, r10, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
.L5:
	str	r3, [r4, #4]
	str	r2, [r4, #8]
.L6:
	mov	r0, #16
	mov	r2, #0
	mov	r3, #0
	add	r1, fp, #1
	cmp	r7, r1
	str	r2, [r4, #32]
	str	r3, [r4, #36]
	str	r5, [r4, #12]
	str	r0, [r4, #16]
	str	r0, [r4, #20]
	str	r8, [r4, #24]
	str	r9, [r4, #40]
	strb	r1, [r4, #44]
	mov	fp, r1
	add	r4, r4, #48
	bne	.L9
.L1:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L3:
	mov	lr, pc
	bx	r6
	tst	r0, #1
	bne	.L7
	mov	r3, #4
	strb	r3, [r4, #28]
	mov	lr, pc
	bx	r6
	mvn	r2, #15
.L12:
	smull	r1, r3, r10, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	stmib	r4, {r2, r8}
	str	r3, [r4]
	b	.L6
.L4:
	mov	r3, #2
	strb	r3, [r4, #28]
	mvn	r3, #15
	str	r3, [r4]
	mov	lr, pc
	bx	r6
	mov	r2, #1
	smull	r1, r3, r10, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl r2
	sub	r0, r0, r3, lsl r2
	add	r0, r0, r0, lsl r2
	lsl	r3, r0, #4
	add	r3, r3, #4
	b	.L5
.L7:
	mov	r3, #3
	strb	r3, [r4, #28]
	mov	lr, pc
	bx	r6
	mvn	r5, #0
	mov	r2, #256
	b	.L12
.L15:
	.align	2
.L14:
	.word	.LANCHOR0
	.word	rand
	.word	715827883
	.size	initializeEnemies, .-initializeEnemies
	.align	2
	.global	updateEnemies
	.syntax unified
	.arm
	.type	updateEnemies, %function
updateEnemies:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subs	r10, r0, #0
	sub	sp, sp, #28
	ble	.L16
	mov	r7, #0
	ldr	r4, .L73
	ldr	r6, .L73+4
	ldr	fp, .L73+8
	b	.L40
.L72:
	cmn	r8, #16
	bge	.L19
	cmp	r5, #1
	beq	.L20
.L21:
	cmn	r9, #16
	bge	.L30
	cmp	r5, #3
	beq	.L31
.L71:
	ldr	r1, [r4, #12]
.L32:
	ldr	r2, [r4, #4]
	add	r2, r2, r1
	ldr	r3, [r4]
	str	r2, [r4, #4]
	ldr	r2, [r4, #8]
	add	r7, r7, #1
	add	r3, r3, r2
	cmp	r10, r7
	str	r3, [r4]
	add	r4, r4, #48
	beq	.L16
.L40:
	ldr	r3, [r4, #20]
	sub	r3, r3, #5
	ldm	r4, {r8, r9}
	str	r3, [sp, #12]
	ldr	r3, [r4, #16]
	sub	r3, r3, #5
	str	r3, [sp, #8]
	add	ip, r9, #2
	ldr	r0, [r6]
	ldr	r1, [r6, #4]
	ldr	r3, [r6, #20]
	ldr	r2, [r6, #16]
	str	ip, [sp, #4]
	add	ip, r8, #2
	str	ip, [sp]
	sub	r2, r2, #5
	ldr	ip, .L73+12
	add	r0, r0, #2
	add	r1, r1, #2
	sub	r3, r3, #5
	ldrb	r5, [r4, #28]	@ zero_extendqisi2
	mov	lr, pc
	bx	ip
	subs	r2, r0, #0
	beq	.L72
	cmp	r5, #1
	beq	.L20
	cmp	r5, #2
	beq	.L26
	cmp	r5, #3
	beq	.L31
	cmp	r5, #4
	beq	.L36
	ldr	r3, [fp]
	cmp	r3, #0
	ldr	r1, [r4, #12]
	bne	.L32
.L37:
	mov	r3, #1
	ldr	r2, .L73+16
	str	r3, [r2]
	mov	r2, #60
	str	r3, [fp]
	ldr	r3, .L73+20
	str	r2, [r3]
	ldr	r2, .L73+24
	ldr	r3, [r2]
	sub	r3, r3, #25
	str	r3, [r2]
	b	.L32
.L19:
	sub	r1, r5, #2
	rsbs	r3, r1, #0
	adc	r3, r3, r1
	cmp	r8, #256
	movle	r3, #0
	cmp	r3, #0
	beq	.L21
.L26:
	mov	r3, #1
	strb	r3, [r4, #28]
	mov	r3, #256
	ldr	r5, .L73+28
	str	r3, [r4]
	str	r2, [sp, #20]
	ldr	r8, [r4, #4]
	mov	lr, pc
	bx	r5
	ldr	r9, .L73+32
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	ldr	r2, [sp, #20]
	cmp	r3, r8
	str	r3, [r4, #4]
	streq	r2, [sp, #20]
	bne	.L29
.L28:
	mov	lr, pc
	bx	r5
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4, #4]
	beq	.L28
	ldr	r2, [sp, #20]
.L29:
	mvn	r3, #0
	mov	r1, #0
.L24:
	str	r3, [r4, #8]
	ldr	r3, [fp]
	rsbs	r3, r3, #1
	movcc	r3, #0
	cmp	r2, #0
	moveq	r3, #0
	cmp	r3, #0
	str	r1, [r4, #12]
	beq	.L32
	b	.L37
.L30:
	sub	r3, r5, #4
	rsbs	r5, r3, #0
	adc	r5, r5, r3
	cmp	r9, #256
	movle	r5, #0
	cmp	r5, #0
	beq	.L71
.L36:
	mov	r3, #3
	ldr	r5, .L73+28
	strb	r3, [r4, #28]
	str	r2, [sp, #20]
	ldr	r8, [r4]
	mov	lr, pc
	bx	r5
	ldr	r9, .L73+32
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	ldr	r2, [sp, #20]
	cmp	r3, r8
	str	r3, [r4]
	streq	r2, [sp, #20]
	bne	.L39
.L38:
	mov	lr, pc
	bx	r5
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4]
	beq	.L38
	ldr	r2, [sp, #20]
.L39:
	mov	r3, #256
	mvn	r1, #0
	str	r3, [r4, #4]
	mov	r3, #0
	b	.L24
.L16:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L20:
	mov	r3, #2
	strb	r3, [r4, #28]
	mvn	r3, #15
	ldr	r5, .L73+28
	str	r3, [r4]
	str	r2, [sp, #20]
	ldr	r8, [r4, #4]
	mov	lr, pc
	bx	r5
	ldr	r9, .L73+32
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	ldr	r2, [sp, #20]
	cmp	r3, r8
	str	r3, [r4, #4]
	streq	r2, [sp, #20]
	bne	.L25
.L23:
	mov	lr, pc
	bx	r5
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4, #4]
	beq	.L23
	ldr	r2, [sp, #20]
.L25:
	mov	r3, #1
	mov	r1, #0
	b	.L24
.L31:
	mov	r3, #4
	ldr	r5, .L73+28
	strb	r3, [r4, #28]
	str	r2, [sp, #20]
	ldr	r8, [r4]
	mov	lr, pc
	bx	r5
	ldr	r9, .L73+32
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	ldr	r2, [sp, #20]
	cmp	r3, r8
	str	r3, [r4]
	streq	r2, [sp, #20]
	bne	.L35
.L34:
	mov	lr, pc
	bx	r5
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4]
	beq	.L34
	ldr	r2, [sp, #20]
.L35:
	mvn	r3, #15
	mov	r1, #1
	str	r3, [r4, #4]
	mov	r3, #0
	b	.L24
.L74:
	.align	2
.L73:
	.word	.LANCHOR0
	.word	player
	.word	immunityActive
	.word	collision
	.word	immunityColor
	.word	immunityDelay
	.word	multiplier
	.word	rand
	.word	715827883
	.size	updateEnemies, .-updateEnemies
	.align	2
	.global	drawEnemies
	.syntax unified
	.arm
	.type	drawEnemies, %function
drawEnemies:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #0
	bxle	lr
	ldr	r2, .L83
	ldr	r3, .L83+4
	ldr	r1, .L83+8
	push	{r4, r5, r6, lr}
	ldr	ip, .L83+12
	ldrh	r5, [r2]
	ldrh	r4, [r3]
	ldr	lr, .L83+16
	add	r0, r1, r0, lsl #3
.L77:
	ldr	r2, [ip]
	ldrb	r3, [ip, #28]	@ zero_extendqisi2
	ldr	r6, [ip, #4]
	sub	r2, r2, r4
	add	r3, r3, #7
	sub	r6, r6, r5
	and	r2, r2, lr
	lsl	r3, r3, #1
	and	r6, r6, #255
	orr	r2, r2, #16384
	orr	r3, r3, #20480
	strh	r6, [r1, #184]	@ movhi
	strh	r2, [r1, #186]	@ movhi
	strh	r3, [r1, #188]	@ movhi
	add	r1, r1, #8
	cmp	r0, r1
	add	ip, ip, #48
	bne	.L77
	pop	{r4, r5, r6, lr}
	bx	lr
.L84:
	.align	2
.L83:
	.word	vOff
	.word	hOff
	.word	shadowOAM
	.word	.LANCHOR0
	.word	511
	.size	drawEnemies, .-drawEnemies
	.global	enemies
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	enemies, %object
	.size	enemies, 192
enemies:
	.space	192
	.ident	"GCC: (devkitARM) 15.2.0"
