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
	ldr	r4, .L37
	ldr	r3, .L37+4
	sub	sp, sp, #8
	mov	lr, pc
	bx	r3
	ldrb	r5, [r4, #12]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L34
	cmp	r5, #3
	beq	.L35
	ldr	r5, .L37+8
	mov	r0, #3
	ldr	r1, .L37+12
	mov	lr, pc
	bx	r5
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L37+16
	ldr	r1, .L37+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L37+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L37+28
	ldr	r1, .L37+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L37+36
	ldr	r1, .L37+40
	mov	lr, pc
	bx	r5
.L30:
	mov	r3, #67108864
	mov	ip, #4608
	ldr	r0, .L37+44
	ldr	r1, .L37+48
	strh	ip, [r3]	@ movhi
	strh	r0, [r3, #10]	@ movhi
	ldrh	r0, [r1]
	ldr	r2, .L37+28
	strh	r0, [r3, #20]	@ movhi
	ldr	r0, .L37+52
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
	beq	.L36
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L36:
	mov	r2, #52
	mov	ip, #36
	str	r2, [r0]
	mov	r2, #60
	str	r3, [r4, #32]
	str	r3, [r4, #36]
	str	r3, [r4, #40]
	ldr	r3, .L37+56
	str	ip, [r1]
	str	r2, [r4, #28]
	mov	lr, pc
	bx	r3
	ldr	r3, .L37+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L37+64
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r2, [r4, #44]
	mov	r3, #10
	mov	r1, #16
	mov	r0, #196
	ldr	r5, .L37+68
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L35:
	ldr	ip, .L37+8
	mov	r0, r5
	ldr	r1, .L37+72
	mov	r6, ip
	mov	lr, pc
	bx	ip
	mov	r0, r5
	mov	r3, #400
	ldr	r2, .L37+16
	ldr	r1, .L37+76
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L37+80
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #256
	ldr	r2, .L37+28
	ldr	r1, .L37+84
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, r5
	ldr	r2, .L37+36
	ldr	r1, .L37+88
	mov	lr, pc
	bx	r6
	b	.L30
.L34:
	ldr	r5, .L37+8
	mov	r0, #3
	ldr	r1, .L37+92
	mov	lr, pc
	bx	r5
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L37+16
	ldr	r1, .L37+96
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L37+100
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L37+28
	ldr	r1, .L37+104
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L37+36
	ldr	r1, .L37+108
	mov	lr, pc
	bx	r5
	b	.L30
.L38:
	.align	2
.L37:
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
	ldr	r5, .L107
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #12
	beq	.L40
	ldr	r3, .L107+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L107+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L40:
	ldr	r4, .L107+12
	ldr	r0, [r4, #48]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L107+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L107+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L41
	ldr	r3, .L107+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L41
	ldr	r3, [r4, #52]
	cmp	r3, #0
	ble	.L99
.L96:
	ldr	r3, [r4, #56]
	cmp	r3, #0
	bne	.L48
.L47:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L107+24
.L97:
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	ldr	r1, .L107+28
	mov	lr, pc
	bx	r1
	ldrh	r3, [r5]
	tst	r3, #512
	bne	.L93
.L98:
	ldr	r5, .L107+32
	ldr	r6, .L107+36
.L51:
	ldr	r3, .L107+40
	mov	lr, pc
	bx	r3
	ldr	r3, .L107+44
	mov	lr, pc
	bx	r3
	mov	r2, #5
	str	r2, [sp]
	ldr	r7, .L107+48
	mov	r3, #10
	mov	r1, #16
	mov	r0, #196
	ldr	r2, [r4, #44]
	mov	lr, pc
	bx	r7
	ldrb	r7, [r4, #12]	@ zero_extendqisi2
	cmp	r7, #1
	beq	.L100
	cmp	r7, #3
	beq	.L101
	mov	r0, #4
	ldr	r3, .L107+52
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L107+56
	mov	lr, pc
	bx	r3
.L54:
	ldr	r0, [r4, #64]
	cmp	r0, #59
	ldr	r2, [r4, #28]
	ldr	r3, [r4, #32]
	beq	.L102
.L56:
	cmp	r3, #0
	ble	.L57
	ldr	r1, [r4, #68]
	rsb	ip, r3, #100
	cmp	ip, r1
	movle	ip, #0
	ldr	r1, [r4, #44]
	addle	r1, r1, #5
	strle	r1, [r4, #44]
	strle	ip, [r4, #68]
	cmp	r3, #99
	movgt	r3, #100
	strgt	r3, [r4, #32]
.L69:
	ldr	ip, .L107+60
	cmp	r1, ip
	ldrgt	r1, .L107+64
	strgt	r1, [r4, #44]
	ldr	r1, [r4, #36]
	cmp	r1, r3
	addlt	r3, r1, #1
	blt	.L62
	subgt	r3, r1, #1
.L62:
	cmp	r2, #0
	str	r3, [r4, #36]
	blt	.L103
	ldr	r2, [r4, #48]
	ldr	r1, [r4, #68]
	adds	r2, r2, #1
	and	r2, r2, #1
	ldr	ip, .L107+68
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #48]
	smull	r2, ip, r1, ip
	add	r3, r0, #1
	ldr	r0, .L107+72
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
	ldr	r3, .L107+76
	str	r1, [r4, #68]
	ldr	r7, .L107+80
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r0, #3
	ldr	r1, .L107+84
	mov	r2, #117440512
	mov	lr, pc
	bx	r7
	ldr	r3, [r4, #60]
	cmp	r3, #0
	ldrh	r0, [r5]
	ldrh	r1, [r6]
	beq	.L68
	mov	ip, #67108864
	ldr	r3, .L107+88
	ldr	r4, .L107+92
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
.L68:
	mov	r3, #67108864
	strh	r0, [r3, #20]	@ movhi
	strh	r1, [r3, #22]	@ movhi
.L39:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L99:
	ldr	r6, .L107+96
	ldr	r0, [r6, #16]
	ldr	r3, [r6]
	ldr	r1, [r6, #4]
	add	r0, r0, r0, lsr #31
	add	r0, r3, r0, asr #1
	ldr	r2, .L107+100
	mov	r3, #512
	ldr	r7, .L107+104
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L46
	ldr	r3, [r6]
	ldr	r0, [r6, #16]
	ldr	r1, [r6, #4]
	add	r0, r0, r3
	ldr	r2, .L107+100
	mov	r3, #512
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L46
	ldr	r1, [r6, #4]
	mov	r3, #512
	ldr	r2, .L107+100
	ldr	r0, [r6]
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L46
.L41:
	ldr	r3, [r4, #52]
	cmp	r3, #0
	bgt	.L96
	ldr	r3, [r4, #40]
	cmp	r3, #0
	bne	.L104
.L50:
	ldrh	r3, [r5]
	tst	r3, #512
	beq	.L98
.L93:
	ldr	r3, .L107+4
	ldrh	r3, [r3]
	ands	r3, r3, #512
	bne	.L98
	ldr	r2, [r4, #60]
	cmp	r2, #0
	moveq	r2, #1
	movne	r2, #0
	str	r2, [r4, #60]
	beq	.L105
	mov	r2, #67108864
	mov	r1, #4608
	ldr	r5, .L107+32
	strh	r1, [r2]	@ movhi
	ldr	r6, .L107+36
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
	b	.L51
.L46:
	ldr	r1, [r6, #4]
	ldr	r3, .L107+88
	ldr	lr, .L107+108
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
	beq	.L106
	mov	r3, #1
	mov	r2, #60
	sub	r0, r0, #25
	str	r0, [r4, #32]
	str	r3, [r4, #56]
	str	r3, [r4, #40]
	str	r2, [r4, #52]
.L48:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L107+24
	b	.L97
.L57:
	mov	r3, #0
	ldr	r1, [r4, #44]
	str	r3, [r4, #32]
	b	.L69
.L102:
	sub	r2, r2, #1
	cmp	r3, #0
	str	r2, [r4, #28]
	ble	.L57
	sub	r3, r3, #1
	str	r3, [r4, #32]
	b	.L56
.L101:
	mov	r0, r7
	ldr	r3, .L107+52
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L107+56
	mov	lr, pc
	bx	r3
	b	.L54
.L100:
	mov	r0, #2
	ldr	r3, .L107+52
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L107+56
	mov	lr, pc
	bx	r3
	b	.L54
.L105:
	ldr	r5, .L107+80
	mov	r3, #144
	mov	r0, #3
	ldr	r2, .L107+112
	ldr	r1, .L107+116
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r0, #3
	ldr	r2, .L107+120
	ldr	r1, .L107+124
	mov	lr, pc
	bx	r5
	mov	r1, #67108864
	mov	lr, #4864
	ldr	r3, .L107+88
	ldr	r2, .L107+128
	ldr	r3, [r3]
	ldr	r7, .L107+92
	ldr	r5, .L107+32
	ldr	r6, .L107+36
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
	b	.L51
.L103:
	mov	lr, #0
	str	lr, [r5]
	mov	r5, #67108864
	ldr	ip, .L107+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	str	lr, [r6]
	stm	ip, {r0, r1, r2, r3}
	ldr	r6, .L107+132
	strh	lr, [r5, #20]	@ movhi
	strh	lr, [r5, #22]	@ movhi
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #12]
	beq	.L39
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #44]
	strb	r3, [r4, #12]
	strne	r2, [r4, #72]
	b	.L39
.L104:
	mov	r0, #0
	ldr	r2, [r4, #16]
	ldr	r3, .L107+24
	strh	r2, [r3, #34]	@ movhi
	ldr	r2, [r4, #20]
	strh	r2, [r3, #44]	@ movhi
	ldr	r2, [r4, #24]
	strh	r2, [r3, #46]	@ movhi
	ldr	r3, .L107+28
	str	r0, [r4, #40]
	mov	lr, pc
	bx	r3
	b	.L50
.L106:
	ldr	r3, .L107+136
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
	b	.L47
.L108:
	.align	2
.L107:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateUI
	.word	83886592
	.word	drawGuessFeedback
	.word	hOff
	.word	vOff
	.word	drawPlayer
	.word	drawUI
	.word	drawNumberSprites
	.word	drawHouses
	.word	drawCorrectHouse
	.word	99998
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
	ldr	r3, .L111
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L111+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L111+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L111+12
	ldr	r2, .L111+16
	ldr	r1, .L111+20
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L111+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L111+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L111+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L112:
	.align	2
.L111:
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
	ldr	r4, .L115
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L115+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L115+8
	ldr	r1, .L115+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L115+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L115+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L115+24
	mov	r1, #90
	ldr	r2, [r3, #72]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L115+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L115+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L115+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L116:
	.align	2
.L115:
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
	ldr	r4, .L126
	sub	sp, sp, #8
	ldr	r3, .L126+4
	strh	r1, [r2]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r5, .L126+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L126+12
	str	r6, [r4, #76]
	str	r6, [r4, #80]
	str	r6, [r4, #84]
	str	r6, [r4, #88]
	mov	lr, pc
	bx	r5
	mov	r3, #720
	mov	r0, #3
	ldr	r2, .L126+16
	ldr	r1, .L126+20
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L126+24
	mov	lr, pc
	bx	r5
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, r6
	bne	.L118
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L126+28
	str	r1, [r4, #92]
	ldr	r1, .L126+32
.L123:
	str	r1, [r4, #96]
	ldr	r1, .L126+36
	str	r1, [r4, #100]
	ldr	r1, .L126+40
	str	r2, [r4, #80]
	str	r1, [r4, #104]
	str	r3, [r4, #84]
.L119:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L126+44
	ldr	r1, .L126+48
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L126+52
	ldr	r1, .L126+56
	mov	lr, pc
	bx	r5
	mov	ip, #67108864
	mov	lr, #8
	mov	r1, #2
	ldr	r2, [r4, #92]
	ldr	r0, .L126+24
	strh	lr, [ip, #8]	@ movhi
	ldr	r2, [r2]
	str	r0, [sp, #4]
	ldr	r0, [r4, #96]
	ldr	r0, [r0]
	mov	r3, #17
	str	r0, [sp]
	ldr	r6, .L126+60
	mov	r0, r1
	mov	lr, pc
	bx	r6
	ldr	r3, [r4, #76]
	ldr	r2, .L126+64
	add	r3, r3, #1
	str	r3, [r4, #76]
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L126+68
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L118:
	cmp	r3, #2
	beq	.L124
	cmp	r3, #4
	beq	.L125
	mov	r3, #3
	ldr	r2, .L126+72
	str	r2, [r4, #92]
	ldr	r2, .L126+76
	str	r6, [r4, #84]
	str	r2, [r4, #96]
	str	r3, [r4, #80]
	b	.L119
.L124:
	ldr	r1, .L126+80
	mov	r2, #3
	str	r1, [r4, #92]
	mov	r3, #1
	ldr	r1, .L126+84
	b	.L123
.L125:
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L126+88
	str	r1, [r4, #92]
	ldr	r1, .L126+92
	str	r1, [r4, #96]
	ldr	r1, .L126+96
	str	r1, [r4, #100]
	ldr	r1, .L126+100
	str	r2, [r4, #80]
	str	r1, [r4, #104]
	str	r3, [r4, #84]
	b	.L119
.L127:
	.align	2
.L126:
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
	ldr	r3, .L187
	ldrh	r3, [r3]
	ldr	r4, .L187+4
	tst	r3, #16
	ldr	r1, [r4, #76]
	ldr	r0, [r4, #80]
	sub	sp, sp, #8
	beq	.L129
	ldr	r2, .L187+8
	ldrh	ip, [r2]
	tst	ip, #16
	bne	.L129
	cmp	r1, r0
	blt	.L184
	ldr	r2, [r4, #84]
	cmp	r2, #0
	beq	.L129
	ldr	r2, [r4, #88]
	cmp	r2, #0
	moveq	r2, #1
	streq	r2, [r4, #88]
.L129:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L134
	ldr	r2, .L187+8
.L131:
	ldrh	r2, [r2]
	ands	ip, r2, #32
	bne	.L134
	cmp	r1, r0
	blt	.L135
	ldr	lr, [r4, #84]
	cmp	lr, #0
	beq	.L136
	ldr	lr, [r4, #88]
	cmp	lr, #1
	beq	.L185
	cmp	r3, #0
	beq	.L139
.L138:
	tst	r2, #8
	beq	.L149
.L145:
	ldr	lr, [r4, #84]
.L144:
	cmp	lr, #0
	bne	.L139
.L146:
	ldr	r3, .L187+12
	mov	lr, pc
	bx	r3
	ldr	r4, .L187+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L187+20
	mov	lr, pc
	bx	r4
.L128:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L134:
	cmp	r3, #0
	beq	.L140
	ldr	r2, .L187+8
.L132:
	ldrh	r3, [r2]
	tst	r3, #8
	bne	.L140
.L149:
	cmp	r1, r0
	blt	.L148
.L141:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L150
	cmp	r3, #2
	beq	.L151
	cmp	r3, #4
	bne	.L186
	mov	r3, #5
	b	.L143
.L136:
	cmp	r3, #0
	beq	.L146
	tst	r2, #8
	beq	.L141
.L140:
	cmp	r1, r0
	blt	.L146
	b	.L145
.L184:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L131
	cmp	r3, #0
	bne	.L132
	b	.L146
.L135:
	cmp	r3, #0
	beq	.L146
	tst	r2, #8
	bne	.L146
.L148:
	ldr	r3, .L187+24
	mov	lr, pc
	bx	r3
	mov	r1, #2
	ldr	r0, [r4, #76]
	ldr	r2, [r4, #92]
	ldr	ip, .L187+28
	ldr	r2, [r2, r0, lsl #2]
	str	ip, [sp, #4]
	ldr	ip, [r4, #96]
	ldr	r0, [ip, r0, lsl #2]
	mov	r3, #17
	str	r0, [sp]
	ldr	ip, .L187+32
	mov	r0, r1
	mov	lr, pc
	bx	ip
	ldr	r3, [r4, #76]
	ldr	r2, [r4, #80]
	add	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #76]
	blt	.L128
	ldr	r3, [r4, #84]
	cmp	r3, #0
	beq	.L128
	add	r2, r4, #100
	ldm	r2, {r2, r3}
	ldr	r5, .L187+28
	ldr	r2, [r2]
	str	r5, [sp, #4]
	ldr	r3, [r3]
	mov	r1, #16
	str	r3, [sp]
	mov	r0, #5
	mov	r3, #12
	ldr	r6, .L187+32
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
	b	.L128
.L185:
	cmp	r3, #0
	str	ip, [r4, #88]
	bne	.L138
.L139:
	ldr	r0, [r4, #88]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L187+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L146
.L150:
	mov	r3, #1
.L143:
	mov	r2, #0
	ldr	ip, .L187+40
	strb	r3, [r4, #12]
	add	r3, ip, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	lr, [r4, #84]
	stm	ip, {r0, r1, r2, r3}
	b	.L144
.L186:
	mov	r2, #0
	ldr	ip, .L187+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L128
.L151:
	mov	r3, #3
	b	.L143
.L188:
	.align	2
.L187:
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
	ldr	r3, .L205
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L199
	ldr	r3, .L205+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L199
	str	lr, [sp, #-4]!
	ldr	lr, .L205+8
	ldr	r1, .L205+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L189
	ldr	r3, .L205+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L205+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L189:
	ldr	lr, [sp], #4
	bx	lr
.L199:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L205+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L205+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L206:
	.align	2
.L205:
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
	ldr	r3, .L212
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L212+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L212+8
	ldr	r2, .L212+12
	add	r3, ip, #48
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L213:
	.align	2
.L212:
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
	ldr	r3, .L223
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L223+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L223+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L223+12
	strb	ip, [r3, #12]
	str	ip, [r3, #44]
	ldr	lr, [sp], #4
	bx	lr
.L224:
	.align	2
.L223:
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
	ldr	r3, .L235
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L234
.L231:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L234:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L231
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L235
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L236:
	.align	2
.L235:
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
