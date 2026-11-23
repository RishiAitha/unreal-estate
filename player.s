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
	mov	r1, #0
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
	bne	.L7
	ldr	r4, .L58
.L8:
	ldr	r3, [r4, #32]
	cmp	r3, #0
	streq	r3, [r4, #36]
	beq	.L6
	ldr	r3, [r4, #24]
	subs	r3, r3, #1
	strne	r3, [r4, #24]
	beq	.L55
.L6:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L7:
	mov	lr, #0
	ldr	r4, .L58
	ldr	r1, .L58+4
	ldr	ip, [r4]
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #4]
	ldr	r3, [r4, #20]
	ldrh	r1, [r1]
	add	r5, ip, r2
	add	r2, r2, r2, lsr #31
	add	r6, ip, r2, asr #1
	tst	r1, #64
	add	r2, r0, r3
	add	r3, r3, r3, lsr #31
	str	lr, [r4, #32]
	strb	lr, [r4, #28]
	add	r8, ip, #2
	sub	r7, r5, #3
	sub	r10, r2, #3
	add	fp, r0, r3, asr #1
	add	r9, r0, #2
	beq	.L47
	ldr	r5, .L58+8
.L11:
	tst	r1, #128
	bne	.L17
	mov	r3, #4
	strb	r3, [r4, #28]
	mov	r3, #1
	str	r3, [r4, #32]
	ldr	r3, [r5]
	sub	r3, r10, r3
	cmp	r3, #159
	ble	.L56
.L17:
	ldr	r6, .L58+12
	tst	r1, #32
	ldr	r3, [r6]
	bne	.L23
	mov	r2, #1
	cmp	r8, r3
	strb	r2, [r4, #28]
	str	r2, [r4, #32]
	bgt	.L57
.L23:
	tst	r1, #16
	bne	.L52
	mov	r2, #2
	strb	r2, [r4, #28]
	mov	r2, #1
	str	r2, [r4, #32]
	sub	r2, r7, r3
	cmp	r2, #239
	ble	.L29
.L52:
	ldr	r2, [r4]
.L28:
	sub	r2, r2, r3
	cmp	r2, #29
	bgt	.L33
	cmp	r3, #0
	ldrgt	r2, [r4, #8]
	subgt	r3, r3, r2
	ldrgt	r2, .L58+12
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
	b	.L8
.L47:
	mov	r3, #3
	strb	r3, [r4, #28]
	mov	r3, #1
	ldr	r5, .L58+8
	str	r3, [r4, #32]
	ldr	r3, [r5]
	cmp	r9, r3
	ble	.L11
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r8
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L12
.L49:
	ldr	r3, .L58+4
	ldrh	r1, [r3]
	b	.L11
.L55:
	mov	r2, #10
	ldr	r0, [r4, #36]
	ldr	r3, .L58+24
	ldr	r1, [r4, #40]
	str	r2, [r4, #24]
	add	r0, r0, #1
	mov	lr, pc
	bx	r3
	str	r1, [r4, #36]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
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
	ldrne	r2, .L58+12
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
.L57:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, r9
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L24
	ldr	r3, .L58+4
	ldrh	r1, [r3]
	ldr	r3, [r6]
	b	.L23
.L29:
	ldr	r0, [r4, #8]
	mov	r1, r9
	mov	r3, #512
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L30
.L54:
	ldr	r3, .L58+12
	ldr	r2, [r4]
	ldr	r3, [r3]
	b	.L28
.L56:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r8
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L18
.L50:
	ldr	r3, .L58+4
	ldrh	r1, [r3]
	b	.L17
.L24:
	ldr	r0, [r4, #8]
	mov	r3, #512
	mov	r1, r10
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	bne	.L25
	ldr	r3, .L58+4
	ldrh	r1, [r3]
	ldr	r3, .L58+12
	ldr	r3, [r3]
	b	.L23
.L12:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r7
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L49
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L58+16
	mov	r0, r6
	ldr	ip, .L58+20
	sub	r1, r9, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	subne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L49
.L18:
	ldr	r1, [r4, #12]
	mov	r3, #512
	mov	r0, r7
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L50
	ldr	r1, [r4, #12]
	mov	r3, #512
	ldr	r2, .L58+16
	mov	r0, r6
	ldr	ip, .L58+20
	add	r1, r10, r1
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldrne	r3, [r4, #4]
	ldrne	r2, [r4, #12]
	addne	r3, r3, r2
	strne	r3, [r4, #4]
	b	.L50
.L30:
	ldr	r0, [r4, #8]
	mov	r1, r10
	mov	r3, #512
	ldr	r2, .L58+16
	ldr	ip, .L58+20
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	beq	.L54
	ldr	r0, [r4, #8]
	mov	r3, #512
	ldr	r2, .L58+16
	mov	r1, fp
	ldr	ip, .L58+20
	add	r0, r7, r0
	mov	lr, pc
	bx	ip
	cmp	r0, #0
	ldr	r2, [r4]
	ldrne	r3, [r4, #8]
	addne	r2, r2, r3
	ldr	r3, .L58+12
	strne	r2, [r4]
	ldr	r3, [r3]
	b	.L28
.L25:
	ldr	r0, [r4, #8]
	ldr	r2, .L58+16
	mov	r3, #512
	mov	r1, fp
	ldr	ip, .L58+20
	sub	r0, r8, r0
	mov	lr, pc
	bx	ip
	ldr	r3, .L58+4
	cmp	r0, #0
	ldrh	r1, [r3]
	ldrne	r2, [r4, #8]
	ldrne	r3, [r4]
	subne	r3, r3, r2
	strne	r3, [r4]
	ldr	r3, .L58+12
	ldr	r3, [r3]
	b	.L23
.L59:
	.align	2
.L58:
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
	ldr	r1, .L62
	ldr	r2, .L62+4
	ldr	ip, .L62+8
	ldr	r0, [r2]
	ldr	r3, [r1]
	ldr	lr, [ip]
	sub	r3, r3, r0
	ldrb	ip, [r1, #28]	@ zero_extendqisi2
	ldr	r0, [r1, #36]
	ldr	r2, [r1, #4]
	add	ip, ip, r0, lsl #5
	lsl	r3, r3, #23
	ldr	r0, .L62+12
	ldr	r1, .L62+16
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
.L63:
	.align	2
.L62:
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
