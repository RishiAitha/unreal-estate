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
	subs	ip, r0, #0
	bxle	lr
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r7, #0
	ldr	r4, .L69
	ldr	r5, .L69+4
	ldr	fp, .L69+8
	ldr	r10, .L69+12
	str	ip, [sp, #16]
	b	.L41
.L68:
	cmn	r8, #16
	bge	.L19
	cmp	r6, #1
	beq	.L20
.L21:
	cmn	r9, #16
	bge	.L30
	cmp	r6, #3
	beq	.L31
.L32:
	add	r0, r4, #8
	ldm	r4, {r2, r3}
	ldm	r0, {r0, r1}
	add	r3, r3, r1
	ldr	r1, [sp, #16]
	add	r7, r7, #1
	add	r2, r2, r0
	cmp	r1, r7
	stm	r4, {r2, r3}
	add	r4, r4, #48
	beq	.L67
.L41:
	ldr	r3, [r4, #20]
	sub	r3, r3, #5
	ldm	r4, {r8, r9}
	ldm	r5, {r0, r1}
	ldrb	r6, [r4, #28]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [r4, #16]
	sub	r3, r3, #5
	str	r3, [sp, #8]
	add	ip, r9, #2
	ldr	r3, [r5, #20]
	ldr	r2, [r5, #16]
	str	ip, [sp, #4]
	add	ip, r8, #2
	str	ip, [sp]
	sub	r2, r2, #5
	ldr	ip, .L69+16
	add	r0, r0, #2
	add	r1, r1, #2
	sub	r3, r3, #5
	mov	lr, pc
	bx	ip
	subs	r2, r0, #0
	beq	.L68
	cmp	r6, #1
	beq	.L20
	cmp	r6, #2
	beq	.L26
	cmp	r6, #3
	beq	.L31
	cmp	r6, #4
	beq	.L42
.L25:
	ldr	r3, [fp]
	ldr	r1, [r10]
	subs	r2, r2, #0
	orr	r3, r3, r1
	movne	r2, #1
	cmp	r3, #0
	movne	r2, #0
	cmp	r2, #0
	beq	.L32
	mov	r0, #1
	ldr	r3, .L69+20
	mov	lr, pc
	bx	r3
	mov	r1, #1
	ldr	r2, .L69+24
	ldr	r3, .L69+28
	ldr	r2, [r2]
	ldr	r0, .L69+32
	cmp	r2, #0
	ldr	r2, [r3]
	str	r1, [r0]
	str	r1, [r10]
	sub	r1, r2, #25
	subne	r2, r2, #35
	str	r1, [r3]
	strne	r2, [r3]
	mov	r2, #60
	ldr	r3, .L69+36
	str	r2, [r3]
	b	.L32
.L19:
	sub	r1, r6, #2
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
	ldr	r6, .L69+40
	str	r3, [r4]
	str	r2, [sp, #20]
	ldr	r8, [r4, #4]
	mov	lr, pc
	bx	r6
	ldr	r9, .L69+44
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	cmp	r3, r8
	str	r3, [r4, #4]
	ldr	r2, [sp, #20]
	bne	.L28
.L29:
	mov	lr, pc
	bx	r6
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4, #4]
	beq	.L29
	ldr	r2, [sp, #20]
.L28:
	mvn	r0, #0
	mov	r1, #0
	str	r0, [r4, #8]
	str	r1, [r4, #12]
	b	.L25
.L30:
	cmp	r9, #256
	ble	.L32
	cmp	r6, #4
	bne	.L32
.L42:
	mov	r3, #3
	ldr	r6, .L69+40
	strb	r3, [r4, #28]
	str	r2, [sp, #20]
	ldr	r8, [r4]
	mov	lr, pc
	bx	r6
	ldr	r9, .L69+44
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	cmp	r3, r8
	str	r3, [r4]
	ldr	r2, [sp, #20]
	bne	.L38
.L39:
	mov	lr, pc
	bx	r6
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4]
	beq	.L39
	ldr	r2, [sp, #20]
.L38:
	mov	r0, #256
	mov	r1, #0
	mvn	r3, #0
	stmib	r4, {r0, r1, r3}
	b	.L25
.L67:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L20:
	mov	r3, #2
	strb	r3, [r4, #28]
	mvn	r3, #15
	ldr	r6, .L69+40
	str	r3, [r4]
	str	r2, [sp, #20]
	ldr	r8, [r4, #4]
	mov	lr, pc
	bx	r6
	ldr	r9, .L69+44
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	cmp	r3, r8
	str	r3, [r4, #4]
	ldr	r2, [sp, #20]
	bne	.L23
.L24:
	mov	lr, pc
	bx	r6
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4, #4]
	beq	.L24
	ldr	r2, [sp, #20]
.L23:
	mov	r0, #1
	mov	r1, #0
	str	r0, [r4, #8]
	str	r1, [r4, #12]
	b	.L25
.L31:
	mov	r3, #4
	ldr	r6, .L69+40
	strb	r3, [r4, #28]
	str	r2, [sp, #20]
	ldr	r8, [r4]
	mov	lr, pc
	bx	r6
	ldr	r9, .L69+44
	smull	r1, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r3, r0, #4
	add	r3, r3, #4
	cmp	r3, r8
	str	r3, [r4]
	ldr	r2, [sp, #20]
	bne	.L34
.L35:
	mov	lr, pc
	bx	r6
	smull	r2, r3, r9, r0
	sub	r3, r3, r0, asr #31
	add	r3, r3, r3, lsl #1
	sub	r0, r0, r3, lsl #1
	add	r0, r0, r0, lsl #1
	lsl	r0, r0, #4
	add	r0, r0, #4
	cmp	r0, r8
	str	r0, [r4]
	beq	.L35
	ldr	r2, [sp, #20]
.L34:
	mvn	r3, #15
	mov	ip, #0
	mov	lr, #1
	stmib	r4, {r3, ip, lr}
	b	.L25
.L70:
	.align	2
.L69:
	.word	.LANCHOR0
	.word	player
	.word	shield
	.word	immunityActive
	.word	collision
	.word	playSFX
	.word	jeapordy
	.word	multiplier
	.word	immunityColor
	.word	immunityDelay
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
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, #512
	ldr	r2, .L83
	ldr	r3, .L83+4
	ldr	lr, [r2]
	ldr	r7, [r3]
	ldr	ip, .L83+8
	lsl	r4, lr, #16
	lsl	r5, r7, #16
	ldr	r2, .L83+12
	lsr	r5, r5, #16
	lsr	r4, r4, #16
	add	r0, ip, r0, lsl #3
.L76:
	ldr	r3, [r2]
	sub	r1, r3, lr
	cmp	r1, #239
	movle	r8, #0
	movgt	r8, #1
	ldr	r9, [r2, #16]
	add	r1, r1, r9
	cmp	r1, #0
	orrle	r8, r8, #1
	cmp	r8, #0
	bne	.L73
	ldr	r1, [r2, #4]
	sub	r8, r1, r5
	sub	r1, r1, r7
	cmp	r1, #159
	movle	r9, #0
	movgt	r9, #1
	ldr	r10, [r2, #20]
	add	r1, r1, r10
	cmp	r1, #0
	orrle	r9, r9, #1
	sub	r3, r3, r4
	lsl	r3, r3, #23
	and	r8, r8, #255
	lsr	r3, r3, #23
	cmp	r9, #0
	orr	r8, r8, #4096
	orr	r3, r3, #16384
	bne	.L73
	strh	r3, [ip, #186]	@ movhi
	ldrb	r3, [r2, #28]	@ zero_extendqisi2
	add	r3, r3, #7
	lsl	r3, r3, #1
	orr	r3, r3, #20480
	strh	r8, [ip, #184]	@ movhi
	strh	r3, [ip, #188]	@ movhi
.L75:
	add	ip, ip, #8
	cmp	ip, r0
	add	r2, r2, #48
	bne	.L76
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L73:
	strh	r6, [ip, #184]	@ movhi
	b	.L75
.L84:
	.align	2
.L83:
	.word	hOff
	.word	vOff
	.word	shadowOAM
	.word	.LANCHOR0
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
