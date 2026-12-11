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
	.file	"state.c"
	.text
	.align	2
	.global	doStart
	.syntax unified
	.arm
	.type	doStart, %function
doStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L18
	push	{r4, lr}
	ldrh	lr, [r3]
	tst	lr, #8
	bne	.L14
	ldr	ip, .L18+4
.L2:
	tst	lr, #4
	beq	.L3
	ldr	r3, .L18+8
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	lr, .L18+12
	addeq	r3, lr, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	lr, {r0, r1, r2, r3}
.L3:
	ldmib	ip, {r2, r3}
	cmp	r2, #2400
	moveq	r2, #1
	addeq	r3, r3, r2
	streq	r3, [ip, #8]
	addne	r2, r2, #1
	cmp	r3, #254
	movgt	r1, #0
	movgt	r3, r1
	strgt	r1, [ip, #8]
	mov	r1, #67108864
	lslle	r3, r3, #16
	lsrle	r3, r3, #16
	str	r2, [ip, #4]
	pop	{r4, lr}
	strh	r3, [r1, #20]	@ movhi
	bx	lr
.L14:
	ldr	r3, .L18+8
	ldrh	r3, [r3]
	ands	r3, r3, #8
	ldreq	r4, .L18+12
	ldr	ip, .L18+4
	addeq	r2, r4, #80
	streq	r3, [ip]
	ldmeq	r2, {r0, r1, r2, r3}
	stmeq	r4, {r0, r1, r2, r3}
	b	.L2
.L19:
	.align	2
.L18:
	.word	oldButtons
	.word	.LANCHOR0
	.word	buttons
	.word	.LANCHOR1
	.size	doStart, .-doStart
	.align	2
	.global	initStart
	.syntax unified
	.arm
	.type	initStart, %function
initStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	ip, #4864
	mov	r5, #67108864
	ldr	r4, .L22
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L22+4
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L22+8
	ldr	r2, .L22+12
	ldr	r1, .L22+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L22+20
	mov	lr, pc
	bx	r4
	mov	ip, #8
	mov	r3, #848
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L22+24
	ldr	r1, .L22+28
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L22+32
	ldr	r1, .L22+36
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #256
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L22+40
	ldr	r1, .L22+44
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L22+48
	ldr	r1, .L22+52
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L22+56
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L22+60
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L23:
	.align	2
.L22:
	.word	DMANow
	.word	startBGPal
	.word	5616
	.word	100696064
	.word	startBGTiles
	.word	startBGMap
	.word	100712448
	.word	startBG1Tiles
	.word	100665344
	.word	startBG1Map
	.word	83886592
	.word	spritesheetPal
	.word	100728832
	.word	spritesheetTiles
	.word	hideSprites
	.word	shadowOAM
	.size	initStart, .-initStart
	.align	2
	.global	initInstructions
	.syntax unified
	.arm
	.type	initInstructions, %function
initInstructions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r2, #4352
	mov	r5, #67108864
	ldr	r3, .L26
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L26+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L26+8
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L26+12
	ldr	r1, .L26+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L26+20
	mov	lr, pc
	bx	r4
	mov	r3, #8
	strh	r3, [r5, #8]	@ movhi
	pop	{r4, r5, r6, lr}
	bx	lr
.L27:
	.align	2
.L26:
	.word	hideSprites
	.word	DMANow
	.word	instructionsBGPal
	.word	100696064
	.word	instructionsBGTiles
	.word	instructionsBGMap
	.size	initInstructions, .-initInstructions
	.align	2
	.global	initGame
	.syntax unified
	.arm
	.type	initGame, %function
initGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L42
	ldr	r3, .L42+4
	sub	sp, sp, #8
	mov	lr, pc
	bx	r3
	ldrb	r5, [r4, #12]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L38
	cmp	r5, #3
	beq	.L39
	ldr	r5, .L42+8
	mov	r0, #3
	ldr	r1, .L42+12
	mov	lr, pc
	bx	r5
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L42+16
	ldr	r1, .L42+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L42+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L42+28
	ldr	r1, .L42+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L42+36
	ldr	r1, .L42+40
	mov	lr, pc
	bx	r5
.L30:
	mov	r3, #67108864
	mov	ip, #4608
	ldr	r0, .L42+44
	ldr	r1, .L42+48
	strh	ip, [r3]	@ movhi
	strh	r0, [r3, #10]	@ movhi
	ldrh	r0, [r1]
	ldr	r2, .L42+28
	strh	r0, [r3, #20]	@ movhi
	ldr	r0, .L42+52
	ldrh	ip, [r2, #34]
	str	ip, [r4, #16]
	ldrh	ip, [r0]
	strh	ip, [r3, #22]	@ movhi
	ldr	r3, [r4]
	ldrh	ip, [r2, #44]
	ldrh	r2, [r2, #46]
	cmp	r3, #0
	str	ip, [r4, #20]
	str	r2, [r4, #24]
	beq	.L40
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L40:
	mov	r2, #52
	mov	ip, #36
	str	r2, [r0]
	mov	r2, #60
	str	r3, [r4, #32]
	str	r3, [r4, #36]
	str	r3, [r4, #40]
	ldr	r3, .L42+56
	str	ip, [r1]
	str	r2, [r4, #28]
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L41
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L42+60
	mov	lr, pc
	bx	r3
.L34:
	ldr	r3, .L42+64
	mov	lr, pc
	bx	r3
	ldr	r3, .L42+68
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r2, [r4, #44]
	mov	r3, #6
	mov	r1, #16
	mov	r0, #196
	ldr	r5, .L42+72
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L39:
	ldr	ip, .L42+8
	mov	r0, r5
	ldr	r1, .L42+76
	mov	r6, ip
	mov	lr, pc
	bx	ip
	mov	r0, r5
	mov	r3, #400
	ldr	r2, .L42+16
	ldr	r1, .L42+80
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L42+84
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #256
	ldr	r2, .L42+28
	ldr	r1, .L42+88
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, r5
	ldr	r2, .L42+36
	ldr	r1, .L42+92
	mov	lr, pc
	bx	r6
	b	.L30
.L38:
	ldr	r5, .L42+8
	mov	r0, #3
	ldr	r1, .L42+96
	mov	lr, pc
	bx	r5
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L42+16
	ldr	r1, .L42+100
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L42+104
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L42+28
	ldr	r1, .L42+108
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L42+36
	ldr	r1, .L42+112
	mov	lr, pc
	bx	r5
	b	.L30
.L41:
	mov	r0, #2
	ldr	r3, .L42+60
	mov	lr, pc
	bx	r3
	b	.L34
.L43:
	.align	2
.L42:
	.word	.LANCHOR0
	.word	hideSprites
	.word	DMANow
	.word	level3BGPal
	.word	100696064
	.word	level3BGTiles
	.word	level3BGMap
	.word	83886592
	.word	spritesheet2Pal
	.word	100728832
	.word	spritesheet2Tiles
	.word	-16376
	.word	hOff
	.word	vOff
	.word	initializePlayer
	.word	initializeEnemies
	.word	initializeHouses
	.word	initializeUI
	.word	drawNumberSprites
	.word	level2BGPal
	.word	level2BGTiles
	.word	level2BGMap
	.word	spritesheet1Pal
	.word	spritesheet1Tiles
	.word	level1BGPal
	.word	level1BGTiles
	.word	level1BGMap
	.word	spritesheetPal
	.word	spritesheetTiles
	.size	initGame, .-initGame
	.align	2
	.global	doGame
	.syntax unified
	.arm
	.type	doGame, %function
doGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r5, .L120
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #12
	beq	.L45
	ldr	r3, .L120+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L120+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L45:
	ldr	r4, .L120+12
	ldr	r0, [r4, #48]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L120+16
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L111
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L120+20
	mov	lr, pc
	bx	r3
.L47:
	ldr	r3, .L120+24
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L49
	ldr	r3, .L120+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L49
	ldr	r3, [r4, #52]
	cmp	r3, #0
	ble	.L112
.L108:
	ldr	r3, [r4, #56]
	cmp	r3, #0
	bne	.L56
.L55:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L120+28
.L109:
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	ldr	r1, .L120+32
	mov	lr, pc
	bx	r1
	ldrh	r3, [r5]
	tst	r3, #512
	bne	.L104
.L110:
	ldr	r5, .L120+36
	ldr	r6, .L120+40
.L59:
	ldr	r3, .L120+44
	mov	lr, pc
	bx	r3
	ldrb	r7, [r4, #12]	@ zero_extendqisi2
	cmp	r7, #1
	beq	.L113
	cmp	r7, #3
	beq	.L114
	mov	r0, #4
	ldr	r3, .L120+48
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L120+52
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L120+56
	mov	lr, pc
	bx	r3
.L62:
	ldr	r3, .L120+60
	mov	lr, pc
	bx	r3
	mov	r2, #5
	str	r2, [sp]
	mov	r3, #6
	mov	r1, #16
	mov	r0, #196
	ldr	r7, .L120+64
	ldr	r2, [r4, #44]
	mov	lr, pc
	bx	r7
	ldr	r0, [r4, #64]
	cmp	r0, #59
	ldr	r3, [r4, #32]
	ldr	r1, [r4, #44]
	beq	.L115
	cmp	r3, #0
	ble	.L65
	ldr	r2, [r4, #28]
.L66:
	ldr	ip, [r4, #68]
	rsb	lr, r3, #100
	cmp	lr, ip
	movle	ip, #0
	addle	r1, r1, #5
	strle	r1, [r4, #44]
	strle	ip, [r4, #68]
	cmp	r3, #100
	ble	.L69
	mov	r3, #100
	str	r3, [r4, #32]
.L67:
	ldr	ip, .L120+68
	cmp	r1, ip
	ldrge	r1, .L120+72
	strge	r1, [r4, #44]
	ldr	r1, [r4, #36]
	cmp	r1, r3
	addlt	r3, r1, #1
	blt	.L74
	subgt	r3, r1, #1
.L74:
	cmp	r2, #0
	str	r3, [r4, #36]
	blt	.L116
	ldr	r2, [r4, #48]
	ldr	r1, [r4, #68]
	adds	r2, r2, #1
	and	r2, r2, #1
	ldr	ip, .L120+76
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #48]
	smull	r2, ip, r1, ip
	add	r3, r0, #1
	ldr	r0, .L120+80
	smull	r2, r0, r3, r0
	asr	r2, r1, #31
	rsb	r2, r2, ip, asr #5
	add	r2, r2, r2, lsl #2
	add	r2, r2, r2, lsl #2
	add	r0, r0, r3
	sub	r1, r1, r2, lsl #2
	asr	r2, r3, #31
	rsb	r2, r2, r0, asr #5
	rsb	r2, r2, r2, lsl #4
	sub	r3, r3, r2, lsl #2
	str	r3, [r4, #64]
	ldr	r3, [r4, #52]
	cmp	r3, #0
	subgt	r3, r3, #1
	strgt	r3, [r4, #52]
	ldr	r3, .L120+84
	str	r1, [r4, #68]
	ldr	r7, .L120+88
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r0, #3
	ldr	r1, .L120+92
	mov	r2, #117440512
	mov	lr, pc
	bx	r7
	ldr	r3, [r4, #60]
	cmp	r3, #0
	ldrh	r0, [r5]
	ldrh	r1, [r6]
	beq	.L80
	mov	ip, #67108864
	ldr	r3, .L120+96
	ldr	r4, .L120+100
	ldr	r3, [r3]
	smull	r2, r4, r3, r4
	asr	r2, r3, #31
	rsb	lr, r2, r4, asr #1
	add	lr, lr, lr, lsl #2
	sub	r2, r2, r4, asr #1
	sub	r3, r3, lr
	rsb	r3, r3, #4
	add	r2, r2, #4
	add	r3, r3, r3, lsl #1
	add	r2, r2, r2, lsl #1
	add	r3, r0, r3, lsl #4
	add	r2, r1, r2, lsl #4
	lsl	r3, r3, #16
	lsl	r2, r2, #16
	lsr	r3, r3, #16
	lsr	r2, r2, #16
	strh	r3, [ip, #16]	@ movhi
	strh	r2, [ip, #18]	@ movhi
.L80:
	mov	r3, #67108864
	strh	r0, [r3, #20]	@ movhi
	strh	r1, [r3, #22]	@ movhi
.L44:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L112:
	ldr	r6, .L120+104
	ldr	r0, [r6, #16]
	ldr	r3, [r6]
	ldr	r1, [r6, #4]
	add	r0, r0, r0, lsr #31
	add	r0, r3, r0, asr #1
	ldr	r2, .L120+108
	mov	r3, #512
	ldr	r7, .L120+112
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L54
	ldr	r3, [r6]
	ldr	r0, [r6, #16]
	ldr	r1, [r6, #4]
	add	r0, r0, r3
	ldr	r2, .L120+108
	mov	r3, #512
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L54
	ldr	r1, [r6, #4]
	mov	r3, #512
	ldr	r2, .L120+108
	ldr	r0, [r6]
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L54
.L49:
	ldr	r3, [r4, #52]
	cmp	r3, #0
	bgt	.L108
	ldr	r3, [r4, #40]
	cmp	r3, #0
	bne	.L117
.L58:
	ldrh	r3, [r5]
	tst	r3, #512
	beq	.L110
.L104:
	ldr	r3, .L120+4
	ldrh	r3, [r3]
	ands	r3, r3, #512
	bne	.L110
	ldr	r2, [r4, #60]
	cmp	r2, #0
	moveq	r2, #1
	movne	r2, #0
	str	r2, [r4, #60]
	beq	.L118
	mov	r2, #67108864
	mov	r1, #4608
	ldr	r5, .L120+36
	strh	r1, [r2]	@ movhi
	ldr	r6, .L120+40
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
	b	.L59
.L54:
	ldr	r1, [r6, #4]
	ldr	r3, .L120+96
	ldr	lr, .L120+116
	add	r1, r1, #8
	ldr	r2, [r6]
	ldr	ip, [r3]
	asr	r3, r1, #31
	smull	r6, r1, lr, r1
	rsb	r3, r3, r1, asr #3
	smull	r1, lr, r2, lr
	asr	r2, r2, #31
	rsb	r2, r2, lr, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	ip, r3
	ldr	r0, [r4, #32]
	beq	.L119
	mov	r3, #1
	mov	r2, #60
	sub	r0, r0, #25
	str	r0, [r4, #32]
	str	r3, [r4, #56]
	str	r3, [r4, #40]
	str	r2, [r4, #52]
.L56:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L120+28
	b	.L109
.L65:
	cmp	r3, #0
	movne	r3, #0
	ldreq	r2, [r4, #28]
	ldrne	r2, [r4, #28]
	strne	r3, [r4, #32]
	b	.L67
.L115:
	ldr	r2, [r4, #28]
	cmp	r3, #0
	sub	r2, r2, #1
	str	r2, [r4, #28]
	ble	.L65
	sub	r3, r3, #1
	cmp	r3, #0
	str	r3, [r4, #32]
	bne	.L66
	b	.L67
.L114:
	mov	r0, r7
	ldr	r3, .L120+48
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L120+52
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L120+56
	mov	lr, pc
	bx	r3
	b	.L62
.L113:
	mov	r0, #2
	ldr	r3, .L120+48
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L120+52
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L120+56
	mov	lr, pc
	bx	r3
	b	.L62
.L111:
	mov	r0, #2
	ldr	r3, .L120+20
	mov	lr, pc
	bx	r3
	b	.L47
.L118:
	ldr	r5, .L120+88
	mov	r3, #144
	mov	r0, #3
	ldr	r2, .L120+120
	ldr	r1, .L120+124
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r0, #3
	ldr	r2, .L120+128
	ldr	r1, .L120+132
	mov	lr, pc
	bx	r5
	mov	r1, #67108864
	mov	lr, #4864
	ldr	r3, .L120+96
	ldr	r2, .L120+136
	ldr	r3, [r3]
	ldr	r7, .L120+100
	ldr	r5, .L120+36
	ldr	r6, .L120+40
	ldr	ip, [r5]
	ldr	r0, [r6]
	strh	lr, [r1]	@ movhi
	strh	r2, [r1, #8]	@ movhi
	smull	r2, r7, r3, r7
	asr	r2, r3, #31
	rsb	lr, r2, r7, asr #1
	add	lr, lr, lr, lsl #2
	sub	r2, r2, r7, asr #1
	sub	r3, r3, lr
	rsb	r3, r3, #4
	add	r2, r2, #4
	add	r3, r3, r3, lsl #1
	add	r2, r2, r2, lsl #1
	add	ip, ip, r3, lsl #4
	add	r3, r0, r2, lsl #4
	lsl	r3, r3, #16
	lsl	r2, ip, #16
	lsr	r2, r2, #16
	lsr	r3, r3, #16
	strh	r2, [r1, #16]	@ movhi
	strh	r3, [r1, #18]	@ movhi
	b	.L59
.L116:
	mov	lr, #0
	str	lr, [r5]
	mov	r5, #67108864
	ldr	ip, .L120+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	str	lr, [r6]
	stm	ip, {r0, r1, r2, r3}
	ldr	r6, .L120+140
	strh	lr, [r5, #20]	@ movhi
	strh	lr, [r5, #22]	@ movhi
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #12]
	beq	.L44
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #44]
	strb	r3, [r4, #12]
	strne	r2, [r4, #72]
	b	.L44
.L117:
	mov	r0, #0
	ldr	r2, [r4, #16]
	ldr	r3, .L120+28
	strh	r2, [r3, #34]	@ movhi
	ldr	r2, [r4, #20]
	strh	r2, [r3, #44]	@ movhi
	ldr	r2, [r4, #24]
	strh	r2, [r3, #46]	@ movhi
	ldr	r3, .L120+32
	str	r0, [r4, #40]
	mov	lr, pc
	bx	r3
	b	.L58
.L69:
	ldr	r3, [r4, #32]
	b	.L67
.L119:
	ldr	r3, .L120+144
	add	r0, r0, #50
	str	r0, [r4, #32]
	mov	lr, pc
	bx	r3
	mov	r1, #0
	mov	r2, #1
	mov	r3, #60
	str	r1, [r4, #56]
	str	r2, [r4, #40]
	str	r3, [r4, #52]
	b	.L55
.L121:
	.align	2
.L120:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateEnemies
	.word	updateUI
	.word	83886592
	.word	drawGuessFeedback
	.word	hOff
	.word	vOff
	.word	drawPlayer
	.word	drawEnemies
	.word	drawHouses
	.word	drawCorrectHouse
	.word	drawUI
	.word	drawNumberSprites
	.word	100000
	.word	99999
	.word	1374389535
	.word	-2004318071
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	correctHouse
	.word	1717986919
	.word	player
	.word	gameCollisionMapBitmap
	.word	colorAt
	.word	715827883
	.word	100712448
	.word	cheatBGTiles
	.word	100671488
	.word	cheatBGMap
	.word	-15348
	.word	hideSprites
	.word	chooseCorrectHouse
	.size	doGame, .-doGame
	.align	2
	.global	initPause
	.syntax unified
	.arm
	.type	initPause, %function
initPause:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r2, #4352
	mov	r5, #67108864
	ldr	r3, .L124
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L124+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L124+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L124+12
	ldr	r2, .L124+16
	ldr	r1, .L124+20
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L124+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L124+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L124+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L125:
	.align	2
.L124:
	.word	hideSprites
	.word	DMANow
	.word	pausePal
	.word	4896
	.word	100696064
	.word	pauseTiles
	.word	pauseMap
	.word	waitForVBlank
	.word	shadowOAM
	.size	initPause, .-initPause
	.align	2
	.global	initWin
	.syntax unified
	.arm
	.type	initWin, %function
initWin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r3, #256
	sub	sp, sp, #8
	ldr	r4, .L128
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L128+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L128+8
	ldr	r1, .L128+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L128+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L128+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L128+24
	mov	r1, #90
	ldr	r2, [r3, #72]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #6
	str	ip, [sp]
	ldr	r5, .L128+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L128+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L128+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L129:
	.align	2
.L128:
	.word	DMANow
	.word	winBGPal
	.word	100696064
	.word	winBGTiles
	.word	winBGMap
	.word	hideSprites
	.word	.LANCHOR0
	.word	drawNumberSprites
	.word	waitForVBlank
	.word	shadowOAM
	.size	initWin, .-initWin
	.align	2
	.global	initMenu
	.syntax unified
	.arm
	.type	initMenu, %function
initMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #67108864
	mov	r1, #4352
	push	{r4, r5, r6, lr}
	mov	r6, #0
	ldr	r4, .L139
	sub	sp, sp, #8
	ldr	r3, .L139+4
	strh	r1, [r2]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r5, .L139+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L139+12
	str	r6, [r4, #76]
	str	r6, [r4, #80]
	str	r6, [r4, #84]
	str	r6, [r4, #88]
	mov	lr, pc
	bx	r5
	mov	r3, #720
	mov	r0, #3
	ldr	r2, .L139+16
	ldr	r1, .L139+20
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L139+24
	mov	lr, pc
	bx	r5
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, r6
	bne	.L131
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L139+28
	str	r1, [r4, #92]
	ldr	r1, .L139+32
.L136:
	str	r1, [r4, #96]
	ldr	r1, .L139+36
	str	r1, [r4, #100]
	ldr	r1, .L139+40
	str	r2, [r4, #80]
	str	r1, [r4, #104]
	str	r3, [r4, #84]
.L132:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L139+44
	ldr	r1, .L139+48
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L139+52
	ldr	r1, .L139+56
	mov	lr, pc
	bx	r5
	mov	ip, #67108864
	mov	lr, #8
	mov	r1, #2
	ldr	r2, [r4, #92]
	ldr	r0, .L139+24
	strh	lr, [ip, #8]	@ movhi
	ldr	r2, [r2]
	str	r0, [sp, #4]
	ldr	r0, [r4, #96]
	ldr	r0, [r0]
	mov	r3, #17
	str	r0, [sp]
	ldr	r6, .L139+60
	mov	r0, r1
	mov	lr, pc
	bx	r6
	ldr	r3, [r4, #76]
	ldr	r2, .L139+64
	add	r3, r3, #1
	str	r3, [r4, #76]
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L139+68
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L131:
	cmp	r3, #2
	beq	.L137
	cmp	r3, #4
	beq	.L138
	mov	r3, #3
	ldr	r2, .L139+72
	str	r2, [r4, #92]
	ldr	r2, .L139+76
	str	r6, [r4, #84]
	str	r2, [r4, #96]
	str	r3, [r4, #80]
	b	.L132
.L137:
	ldr	r1, .L139+80
	mov	r2, #3
	str	r1, [r4, #92]
	mov	r3, #1
	ldr	r1, .L139+84
	b	.L136
.L138:
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L139+88
	str	r1, [r4, #92]
	ldr	r1, .L139+92
	str	r1, [r4, #96]
	ldr	r1, .L139+96
	str	r1, [r4, #100]
	ldr	r1, .L139+100
	str	r2, [r4, #80]
	str	r1, [r4, #104]
	str	r3, [r4, #84]
	b	.L132
.L140:
	.align	2
.L139:
	.word	.LANCHOR0
	.word	hideSprites
	.word	DMANow
	.word	menuPal
	.word	100696064
	.word	menuTiles
	.word	menuMap
	.word	openingDialogue
	.word	openingDialogueSizes
	.word	menu1Options
	.word	menu1OptionSizes
	.word	83886592
	.word	menuSpritesheetPal
	.word	100728832
	.word	menuSpritesheetTiles
	.word	drawDialogue
	.word	waitForVBlank
	.word	shadowOAM
	.word	endingDialogue
	.word	endingDialogueSizes
	.word	menu1Dialogue
	.word	menu1DialogueSizes
	.word	menu2Dialogue
	.word	menu2DialogueSizes
	.word	menu2Options
	.word	menu2OptionSizes
	.size	initMenu, .-initMenu
	.align	2
	.global	doMenu
	.syntax unified
	.arm
	.type	doMenu, %function
doMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L200
	ldrh	r3, [r3]
	ldr	r4, .L200+4
	tst	r3, #16
	ldr	r1, [r4, #76]
	ldr	r0, [r4, #80]
	sub	sp, sp, #8
	beq	.L142
	ldr	r2, .L200+8
	ldrh	ip, [r2]
	tst	ip, #16
	bne	.L142
	cmp	r1, r0
	blt	.L197
	ldr	r2, [r4, #84]
	cmp	r2, #0
	beq	.L142
	ldr	r2, [r4, #88]
	cmp	r2, #0
	moveq	r2, #1
	streq	r2, [r4, #88]
.L142:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L147
	ldr	r2, .L200+8
.L144:
	ldrh	r2, [r2]
	ands	ip, r2, #32
	bne	.L147
	cmp	r1, r0
	blt	.L148
	ldr	lr, [r4, #84]
	cmp	lr, #0
	beq	.L149
	ldr	lr, [r4, #88]
	cmp	lr, #1
	beq	.L198
	cmp	r3, #0
	beq	.L152
.L151:
	tst	r2, #8
	beq	.L162
.L158:
	ldr	lr, [r4, #84]
.L157:
	cmp	lr, #0
	bne	.L152
.L159:
	ldr	r3, .L200+12
	mov	lr, pc
	bx	r3
	ldr	r4, .L200+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L200+20
	mov	lr, pc
	bx	r4
.L141:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L147:
	cmp	r3, #0
	beq	.L153
	ldr	r2, .L200+8
.L145:
	ldrh	r3, [r2]
	tst	r3, #8
	bne	.L153
.L162:
	cmp	r1, r0
	blt	.L161
.L154:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L163
	cmp	r3, #2
	beq	.L164
	cmp	r3, #4
	bne	.L199
	mov	r3, #5
	b	.L156
.L149:
	cmp	r3, #0
	beq	.L159
	tst	r2, #8
	beq	.L154
.L153:
	cmp	r1, r0
	blt	.L159
	b	.L158
.L197:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L144
	cmp	r3, #0
	bne	.L145
	b	.L159
.L148:
	cmp	r3, #0
	beq	.L159
	tst	r2, #8
	bne	.L159
.L161:
	ldr	r3, .L200+24
	mov	lr, pc
	bx	r3
	mov	r1, #2
	ldr	r0, [r4, #76]
	ldr	r2, [r4, #92]
	ldr	ip, .L200+28
	ldr	r2, [r2, r0, lsl #2]
	str	ip, [sp, #4]
	ldr	ip, [r4, #96]
	ldr	r0, [ip, r0, lsl #2]
	mov	r3, #17
	str	r0, [sp]
	ldr	ip, .L200+32
	mov	r0, r1
	mov	lr, pc
	bx	ip
	ldr	r3, [r4, #76]
	ldr	r2, [r4, #80]
	add	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #76]
	blt	.L141
	ldr	r3, [r4, #84]
	cmp	r3, #0
	beq	.L141
	add	r2, r4, #100
	ldm	r2, {r2, r3}
	ldr	r5, .L200+28
	ldr	r2, [r2]
	str	r5, [sp, #4]
	ldr	r3, [r3]
	mov	r1, #16
	str	r3, [sp]
	mov	r0, #5
	mov	r3, #12
	ldr	r6, .L200+32
	mov	lr, pc
	bx	r6
	add	r2, r4, #100
	ldm	r2, {r2, ip}
	ldr	r2, [r2, #4]
	str	r5, [sp, #4]
	ldr	ip, [ip, #4]
	mov	r3, #12
	mov	r1, #16
	mov	r0, #19
	str	ip, [sp]
	mov	lr, pc
	bx	r6
	b	.L141
.L198:
	cmp	r3, #0
	str	ip, [r4, #88]
	bne	.L151
.L152:
	ldr	r0, [r4, #88]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L200+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L159
.L163:
	mov	r3, #1
.L156:
	mov	r2, #0
	ldr	ip, .L200+40
	strb	r3, [r4, #12]
	add	r3, ip, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	lr, [r4, #84]
	stm	ip, {r0, r1, r2, r3}
	b	.L157
.L199:
	mov	r2, #0
	ldr	ip, .L200+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L141
.L164:
	mov	r3, #3
	b	.L156
.L201:
	.align	2
.L200:
	.word	oldButtons
	.word	.LANCHOR0
	.word	buttons
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	clearDialogue
	.word	menuMap
	.word	drawDialogue
	.word	drawButton
	.word	.LANCHOR1
	.size	doMenu, .-doMenu
	.align	2
	.global	doInstructions
	.syntax unified
	.arm
	.type	doInstructions, %function
doInstructions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L218
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L212
	ldr	r3, .L218+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L212
	str	lr, [sp, #-4]!
	ldr	lr, .L218+8
	ldr	r1, .L218+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L202
	ldr	r3, .L218+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L218+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L202:
	ldr	lr, [sp], #4
	bx	lr
.L212:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L218+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L218+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L219:
	.align	2
.L218:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doInstructions, .-doInstructions
	.align	2
	.global	doPause
	.syntax unified
	.arm
	.type	doPause, %function
doPause:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L225
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L225+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L225+8
	ldr	r2, .L225+12
	add	r3, ip, #48
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L226:
	.align	2
.L225:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doPause, .-doPause
	.align	2
	.global	doWin
	.syntax unified
	.arm
	.type	doWin, %function
doWin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L236
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L236+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L236+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L236+12
	strb	ip, [r3, #12]
	str	ip, [r3, #44]
	ldr	lr, [sp], #4
	bx	lr
.L237:
	.align	2
.L236:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doWin, .-doWin
	.align	2
	.global	driveStates
	.syntax unified
	.arm
	.type	driveStates, %function
driveStates:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L248
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L247
.L244:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L247:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L244
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L248
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L249:
	.align	2
.L248:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	currentOptionSizes
	.global	currentButtonOptions
	.global	currentDialogueSizes
	.global	currentDialogueList
	.global	buttonPos
	.global	buttonActive
	.global	dialogueMax
	.global	dialogueCount
	.global	bg1hOff
	.global	bgShiftDelay
	.global	immunityDelay
	.global	scoreDelay
	.global	timerDelay
	.global	playerDelay
	.global	cheatActive
	.global	originalColors
	.global	immunityColor
	.global	immunityActive
	.global	timer
	.global	displayMult
	.global	multiplier
	.global	highScore
	.global	score
	.global	fromPause
	.global	current_progress
	.global	current_state
	.global	game_states
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	current_state, %object
	.size	current_state, 16
current_state:
	.word	0
	.byte	0
	.space	3
	.word	initStart
	.word	doStart
	.type	game_states, %object
	.size	game_states, 96
game_states:
	.word	0
	.byte	0
	.space	3
	.word	initStart
	.word	doStart
	.word	1
	.byte	0
	.space	3
	.word	initInstructions
	.word	doInstructions
	.word	2
	.byte	0
	.space	3
	.word	initGame
	.word	doGame
	.word	3
	.byte	0
	.space	3
	.word	initPause
	.word	doPause
	.word	4
	.byte	0
	.space	3
	.word	initMenu
	.word	doMenu
	.word	5
	.byte	0
	.space	3
	.word	initWin
	.word	doWin
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	fromPause, %object
	.size	fromPause, 4
fromPause:
	.space	4
	.type	bgShiftDelay, %object
	.size	bgShiftDelay, 4
bgShiftDelay:
	.space	4
	.type	bg1hOff, %object
	.size	bg1hOff, 4
bg1hOff:
	.space	4
	.type	current_progress, %object
	.size	current_progress, 1
current_progress:
	.space	1
	.space	3
	.type	originalColors, %object
	.size	originalColors, 12
originalColors:
	.space	12
	.type	timer, %object
	.size	timer, 4
timer:
	.space	4
	.type	multiplier, %object
	.size	multiplier, 4
multiplier:
	.space	4
	.type	displayMult, %object
	.size	displayMult, 4
displayMult:
	.space	4
	.type	immunityActive, %object
	.size	immunityActive, 4
immunityActive:
	.space	4
	.type	score, %object
	.size	score, 4
score:
	.space	4
	.type	playerDelay, %object
	.size	playerDelay, 4
playerDelay:
	.space	4
	.type	immunityDelay, %object
	.size	immunityDelay, 4
immunityDelay:
	.space	4
	.type	immunityColor, %object
	.size	immunityColor, 4
immunityColor:
	.space	4
	.type	cheatActive, %object
	.size	cheatActive, 4
cheatActive:
	.space	4
	.type	timerDelay, %object
	.size	timerDelay, 4
timerDelay:
	.space	4
	.type	scoreDelay, %object
	.size	scoreDelay, 4
scoreDelay:
	.space	4
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.type	dialogueCount, %object
	.size	dialogueCount, 4
dialogueCount:
	.space	4
	.type	dialogueMax, %object
	.size	dialogueMax, 4
dialogueMax:
	.space	4
	.type	buttonActive, %object
	.size	buttonActive, 4
buttonActive:
	.space	4
	.type	buttonPos, %object
	.size	buttonPos, 4
buttonPos:
	.space	4
	.type	currentDialogueList, %object
	.size	currentDialogueList, 4
currentDialogueList:
	.space	4
	.type	currentDialogueSizes, %object
	.size	currentDialogueSizes, 4
currentDialogueSizes:
	.space	4
	.type	currentButtonOptions, %object
	.size	currentButtonOptions, 4
currentButtonOptions:
	.space	4
	.type	currentOptionSizes, %object
	.size	currentOptionSizes, 4
currentOptionSizes:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
