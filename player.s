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
	.file	"player.c"
	.text
	.align	2
	.global	initializePlayer
	.syntax unified
	.arm
	.type	initializePlayer, %function
initializePlayer:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, #124
	push	{r4, r5, fp}
	mov	r2, #1
	mov	fp, #0
	mov	ip, #0
	ldr	r3, .L4
	str	r1, [r3]
	mov	r1, #0
	mov	r4, #16
	mov	r5, #16
	str	fp, [r3, #32]
	str	ip, [r3, #36]
	strb	r2, [r3, #44]
	mov	ip, #100
	mov	r0, #10
	str	r2, [r3, #8]
	str	r2, [r3, #12]
	mov	r2, #3
	strb	r1, [r3, #28]
	str	r4, [r3, #16]
	str	r5, [r3, #20]
	str	ip, [r3, #4]
	str	r0, [r3, #24]
	str	r2, [r3, #40]
	pop	{r4, r5, fp}
	bx	lr
.L5:
	.align	2
.L4:
	.word	.LANCHOR0
	.size	initializePlayer, .-initializePlayer
	.align	2
	.global	updatePlayer
	.syntax unified
	.arm
	.type	updatePlayer, %function
updatePlayer:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	ip, #0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L56
	ldr	r8, .L56+4
	ldr	r0, [r4]
	ldr	r2, [r4, #16]
	ldr	r6, [r4, #4]
	ldr	r3, [r4, #20]
	add	r5, r0, r2
	ldrh	r1, [r8]
	add	r2, r2, r2, lsr #31
	add	r10, r0, r2, asr #1
	add	r2, r6, r3
	add	r3, r3, r3, lsr #31
	sub	sp, sp, #12
	add	r3, r6, r3, asr #1
	tst	r1, #64
	str	ip, [r4, #32]
	strb	ip, [r4, #28]
	str	r3, [sp, #4]
	add	r9, r0, #2
	sub	r5, r5, #3
	sub	fp, r2, #3
	add	r6, r6, #2
	beq	.L45
	ldr	r7, .L56+8
.L9:
	tst	r1, #128
	bne	.L15
	mov	r3, #4
	strb	r3, [r4, #28]
	mov	r3, #1
	str	r3, [r4, #32]
	ldr	r3, [r7]
	sub	r3, fp, r3
	cmp	r3, #159
	ble	.L53
.L15:
	ldr	r10, .L56+12
	tst	r1, #32
	ldr	r3, [r10]
	bne	.L21
	mov	r2, #1
	cmp	r9, r3
	strb	r2, [r4, #28]
	str	r2, [r4, #32]
	bgt	.L54
.L21:
	tst	r1, #16
	beq	.L25
	ldr	r2, [r4]
	ldr	r1, [r4, #32]
.L26:
	sub	r2, r2, r3
	cmp	r2, #29
	bgt	.L31
	cmp	r3, #0
	ldrgt	r2, [r4, #8]
	subgt	r3, r3, r2
	strgt	r3, [r10]
.L32:
	ldr	r2, [r7]
	ldr	r3, [r4, #4]
	sub	r3, r3, r2
	cmp	r3, #19
	bgt	.L33
	cmp	r2, #0
	ldrgt	r3, [r4, #12]
	subgt	r2, r2, r3
	strgt	r2, [r7]
.L34:
	cmp	r1, #0
	streq	r1, [r4, #36]
	beq	.L6
	ldr	r3, [r4, #24]
	subs	r3, r3, #1
	strne	r3, [r4, #24]
	beq	.L55
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L33:
	cmp	r2, #103
	movle	r0, #1
	movgt	r0, #0
	cmp	r3, #124
	movle	r0, #0
	cmp	r0, #0
	ldrne	r3, [r4, #12]
	addne	r3, r3, r2
	strne	r3, [r7]
	b	.L34
.L31:
	sub	r5, r5, r3
	cmp	r5, #161
	movgt	r5, #1
	movle	r5, #0
	cmp	r3, #71
	movgt	r5, #0
	cmp	r5, #0
	ldrne	r2, [r4, #8]
	addne	r3, r2, r3
	strne	r3, [r10]
	b	.L32
.L25:
	mov	r2, #2
	mov	r1, #1
	strb	r2, [r4, #28]
	sub	r2, r5, r3
	cmp	r2, #239
	str	r1, [r4, #32]
	ble	.L27
	ldr	r2, [r4]
	b	.L26
.L45:
	mov	r3, #3
	strb	r3, [r4, #28]
	mov	r3, #1
	ldr	r7, .L56+8
	str	r3, [r4, #32]
	ldr	r3, [r7]
	cmp	r6, r3
	ble	.L9
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r9
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	sub	r1, r6, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L10
.L47:
	ldrh	r1, [r8]
	b	.L9
.L55:
	mov	r2, #10
	ldr	r0, [r4, #36]
	ldr	r3, .L56+24
	ldr	r1, [r4, #40]
	str	r2, [r4, #24]
	add	r0, r0, #1
	mov	lr, pc
	bx	r3
	str	r1, [r4, #36]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L54:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, r6
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	sub	r0, r9, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L22
.L49:
	ldrh	r1, [r8]
	ldr	r3, [r10]
	b	.L21
.L27:
	ldr	r0, [r4, #8]
	mov	r1, r6
	mov	r3, #512
	ldr	r2, .L56+16
	ldr	r6, .L56+20
	add	r0, r5, r0
	mov	lr, pc
	bx	r6
	cmp	r0, #0
	bne	.L28
.L51:
	ldr	r2, [r4]
	ldr	r3, [r10]
	ldr	r1, [r4, #32]
	b	.L26
.L53:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r9
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	add	r1, fp, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L16
.L48:
	ldrh	r1, [r8]
	b	.L15
.L22:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, fp
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	sub	r0, r9, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L49
	ldr	r0, [r4, #8]
	mov	r3, #512
	ldr	r2, .L56+16
	ldr	r1, [sp, #4]
	ldr	ip, .L56+20
	sub	r0, r9, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4]
	ldrne	r2, [r4, #8]
	subne	r3, r3, r2
	strne	r3, [r4]
	ldrh	r1, [r8]
	ldr	r3, [r10]
	b	.L21
.L10:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r5
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	sub	r1, r6, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L47
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L56+16
	mov	r0, r10
	ldr	ip, .L56+20
	sub	r1, r6, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	subne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L47
.L28:
	ldr	r0, [r4, #8]
	mov	r1, fp
	mov	r3, #512
	ldr	r2, .L56+16
	add	r0, r5, r0
	mov	lr, pc
	bx	r6
	cmp	r0, #0
	beq	.L51
	ldr	r0, [r4, #8]
	mov	r3, #512
	ldr	r1, [sp, #4]
	ldr	r2, .L56+16
	add	r0, r5, r0
	mov	lr, pc
	bx	r6
	cmp	r0, #0
	ldr	r2, [r4]
	ldrne	r3, [r4, #8]
	addne	r2, r2, r3
	strne	r2, [r4]
	ldr	r3, [r10]
	ldr	r1, [r4, #32]
	b	.L26
.L16:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r5
	ldr	r2, .L56+16
	ldr	ip, .L56+20
	add	r1, fp, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L48
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L56+16
	mov	r0, r10
	ldr	ip, .L56+20
	add	r1, fp, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	addne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L48
.L57:
	.align	2
.L56:
	.word	.LANCHOR0
	.word	buttons
	.word	vOff
	.word	hOff
	.word	gameCollisionMapBitmap
	.word	colorAt
	.word	__aeabi_idivmod
	.size	updatePlayer, .-updatePlayer
	.align	2
	.global	drawPlayer
	.syntax unified
	.arm
	.type	drawPlayer, %function
drawPlayer:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	ldr	r1, .L60
	ldr	r2, .L60+4
	ldr	ip, .L60+8
	ldr	r0, [r2]
	ldr	r3, [r1]
	ldr	lr, [ip]
	sub	r3, r3, r0
	ldrb	ip, [r1, #28]	@ zero_extendqisi2
	ldr	r0, [r1, #36]
	ldr	r2, [r1, #4]
	add	ip, ip, r0, lsl #5
	lsl	r3, r3, #23
	ldr	r0, .L60+12
	ldr	r1, .L60+16
	sub	r2, r2, lr
	lsr	r3, r3, #23
	and	r0, r0, ip, lsl #1
	and	r2, r2, #255
	orr	r3, r3, #16384
	strh	r3, [r1, #10]	@ movhi
	strh	r2, [r1, #8]	@ movhi
	strh	r0, [r1, #12]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L61:
	.align	2
.L60:
	.word	.LANCHOR0
	.word	hOff
	.word	vOff
	.word	1022
	.word	shadowOAM
	.size	drawPlayer, .-drawPlayer
	.global	player
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	player, %object
	.size	player, 48
player:
	.space	48
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
