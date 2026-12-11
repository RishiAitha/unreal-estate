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
	mov	r2, #3
	mov	r1, #124
	push	{r4, r5, fp}
	mov	ip, #0
	mov	fp, #0
	ldr	r3, .L4
	str	r1, [r3]
	str	r2, [r3, #8]
	mov	r1, #2
	str	r2, [r3, #12]
	str	r2, [r3, #40]
	mov	r2, #1
	mov	r4, #16
	mov	r5, #16
	str	fp, [r3, #32]
	str	ip, [r3, #36]
	mov	r0, #10
	mov	ip, #100
	strb	r1, [r3, #28]
	strb	r2, [r3, #44]
	str	r4, [r3, #16]
	str	r5, [r3, #20]
	str	ip, [r3, #4]
	str	r0, [r3, #24]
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L56
	beq	.L8
	ldr	r2, [r4]
	ldr	r3, [r4, #16]
	add	r0, r2, r3
	add	r3, r3, r3, lsr #31
	add	r6, r2, r3, asr #1
	mov	r3, #0
	add	r8, r2, #2
	ldr	r2, .L56+4
	ldr	r1, [r4, #4]
	str	r3, [r4, #32]
	ldrh	r2, [r2]
	ldr	r3, [r4, #20]
	sub	r7, r0, #3
	tst	r2, #64
	add	r0, r1, r3
	add	r3, r3, r3, lsr #31
	sub	r10, r0, #3
	add	fp, r1, r3, asr #1
	add	r9, r1, #2
	beq	.L46
	ldr	r5, .L56+8
.L11:
	tst	r2, #128
	bne	.L17
	mov	r3, #4
	strb	r3, [r4, #28]
	mov	r3, #1
	str	r3, [r4, #32]
	ldr	r3, [r5]
	sub	r3, r10, r3
	cmp	r3, #159
	ble	.L54
.L17:
	ldr	r6, .L56+12
	tst	r2, #32
	ldr	r3, [r6]
	bne	.L23
	mov	r1, #1
	cmp	r8, r3
	strb	r1, [r4, #28]
	str	r1, [r4, #32]
	bgt	.L55
.L23:
	tst	r2, #16
	bne	.L51
	mov	r2, #2
	strb	r2, [r4, #28]
	mov	r2, #1
	str	r2, [r4, #32]
	sub	r2, r7, r3
	cmp	r2, #239
	ble	.L29
.L51:
	ldr	r2, [r4]
.L28:
	sub	r2, r2, r3
	cmp	r2, #29
	bgt	.L33
	cmp	r3, #0
	ldrgt	r2, [r4, #8]
	subgt	r3, r3, r2
	ldrgt	r2, .L56+12
	strgt	r3, [r2]
.L34:
	ldr	r2, [r5]
	ldr	r3, [r4, #4]
	sub	r3, r3, r2
	cmp	r3, #19
	bgt	.L35
	cmp	r2, #0
	ldrgt	r3, [r4, #12]
	subgt	r2, r2, r3
	strgt	r2, [r5]
.L8:
	ldr	r3, [r4, #24]
	subs	r3, r3, #1
	strne	r3, [r4, #24]
	bne	.L6
	mov	r2, #10
	ldr	r0, [r4, #36]
	ldr	r3, .L56+16
	ldr	r1, [r4, #40]
	str	r2, [r4, #24]
	add	r0, r0, #1
	mov	lr, pc
	bx	r3
	str	r1, [r4, #36]
.L6:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L46:
	mov	r3, #3
	strb	r3, [r4, #28]
	mov	r3, #1
	ldr	r5, .L56+8
	str	r3, [r4, #32]
	ldr	r3, [r5]
	cmp	r9, r3
	ble	.L11
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r8
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L12
.L48:
	ldr	r3, .L56+4
	ldrh	r2, [r3]
	b	.L11
.L33:
	sub	r2, r7, r3
	cmp	r2, #161
	movgt	r2, #1
	movle	r2, #0
	cmp	r3, #71
	movgt	r2, #0
	cmp	r2, #0
	ldrne	r2, [r4, #8]
	addne	r3, r2, r3
	ldrne	r2, .L56+12
	strne	r3, [r2]
	b	.L34
.L35:
	cmp	r2, #103
	movle	r1, #1
	movgt	r1, #0
	cmp	r3, #124
	movle	r1, #0
	cmp	r1, #0
	ldrne	r3, [r4, #12]
	addne	r3, r3, r2
	strne	r3, [r5]
	b	.L8
.L55:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, r9
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L24
	ldr	r3, .L56+4
	ldrh	r2, [r3]
	ldr	r3, [r6]
	b	.L23
.L29:
	ldr	r0, [r4, #8]
	mov	r1, r9
	mov	r3, #512
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L30
.L53:
	ldr	r3, .L56+12
	ldr	r2, [r4]
	ldr	r3, [r3]
	b	.L28
.L54:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r8
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L18
.L49:
	ldr	r3, .L56+4
	ldrh	r2, [r3]
	b	.L17
.L24:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, r10
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L25
	ldr	r3, .L56+4
	ldrh	r2, [r3]
	ldr	r3, .L56+12
	ldr	r3, [r3]
	b	.L23
.L12:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r7
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L48
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L56+20
	mov	r0, r6
	ldr	ip, .L56+24
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	subne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L48
.L18:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r7
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L49
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L56+20
	mov	r0, r6
	ldr	ip, .L56+24
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	addne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L49
.L30:
	ldr	r0, [r4, #8]
	mov	r1, r10
	mov	r3, #512
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L53
	ldr	r0, [r4, #8]
	mov	r3, #512
	ldr	r2, .L56+20
	mov	r1, fp
	ldr	ip, .L56+24
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldr	r2, [r4]
	ldrne	r3, [r4, #8]
	addne	r2, r2, r3
	ldr	r3, .L56+12
	strne	r2, [r4]
	ldr	r3, [r3]
	b	.L28
.L25:
	ldr	r0, [r4, #8]
	mov	r1, fp
	mov	r3, #512
	ldr	r2, .L56+20
	ldr	ip, .L56+24
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	ldr	r3, .L56+4
	cmp	r0, #0
	ldrh	r2, [r3]
	ldrne	r1, [r4, #8]
	ldrne	r3, [r4]
	subne	r3, r3, r1
	strne	r3, [r4]
	ldr	r3, .L56+12
	ldr	r3, [r3]
	b	.L23
.L57:
	.align	2
.L56:
	.word	.LANCHOR0
	.word	buttons
	.word	vOff
	.word	hOff
	.word	__aeabi_idivmod
	.word	gameCollisionMapBitmap
	.word	colorAt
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
	ldr	r0, .L60
	ldr	r1, .L60+4
	str	lr, [sp, #-4]!
	ldr	r3, [r0]
	ldr	lr, [r1]
	ldr	ip, .L60+8
	ldr	r1, [r0, #4]
	ldr	ip, [ip]
	sub	r3, r3, lr
	lsl	r3, r3, #23
	sub	r1, r1, ip
	lsr	r3, r3, #23
	ldr	ip, .L60+12
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	orr	r3, r3, #16384
	strh	r3, [ip, #2]	@ movhi
	and	r1, r1, #255
	ldr	r3, [r0, #32]
	orr	r1, r1, #4096
	ldr	r0, [r0, #36]
	sub	r2, r2, #1
	strh	r1, [ip]	@ movhi
	add	r3, r2, r3, lsl #2
	ldr	r1, .L60+16
	add	r3, r3, r0, lsl #5
	and	r3, r1, r3, lsl #1
	orr	r3, r3, #4096
	strh	r3, [ip, #4]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L61:
	.align	2
.L60:
	.word	.LANCHOR0
	.word	hOff
	.word	vOff
	.word	shadowOAM
	.word	1022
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
