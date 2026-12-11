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
	cmp	r2, #1200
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
	.global	initPause
	.syntax unified
	.arm
	.type	initPause, %function
initPause:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #24
	ldr	r3, .L21
	ldr	r0, .L21+4
	ldr	r1, .L21+8
	strh	r0, [r3]	@ movhi
	strh	r1, [r3, #2]	@ movhi
	strh	r2, [r3, #4]	@ movhi
	bx	lr
.L22:
	.align	2
.L21:
	.word	shadowOAM
	.word	16448
	.word	-16296
	.size	initPause, .-initPause
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d, %d, %d, %d\000"
	.text
	.align	2
	.global	initStart
	.syntax unified
	.arm
	.type	initStart, %function
initStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	ip, #57
	push	{r4, r5, lr}
	sub	sp, sp, #12
	str	ip, [sp]
	mov	r3, #48
	mov	r2, #90
	mov	r1, #65
	ldr	r0, .L25
	ldr	r4, .L25+4
	mov	lr, pc
	bx	r4
	mov	r5, #67108864
	mov	ip, #4864
	ldr	r4, .L25+8
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L25+12
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L25+16
	ldr	r2, .L25+20
	ldr	r1, .L25+24
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L25+28
	mov	lr, pc
	bx	r4
	mov	ip, #8
	mov	r3, #288
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L25+32
	ldr	r1, .L25+36
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L25+40
	ldr	r1, .L25+44
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #256
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L25+48
	ldr	r1, .L25+52
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L25+56
	ldr	r1, .L25+60
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L25+64
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L25+68
	mov	lr, pc
	bx	r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L26:
	.align	2
.L25:
	.word	.LC0
	.word	mgba_printf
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
	ldr	r3, .L29
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L29+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L29+8
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L29+12
	ldr	r1, .L29+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L29+20
	mov	lr, pc
	bx	r4
	mov	r3, #8
	strh	r3, [r5, #8]	@ movhi
	pop	{r4, r5, r6, lr}
	bx	lr
.L30:
	.align	2
.L29:
	.word	hideSprites
	.word	DMANow
	.word	instructionsBGPal
	.word	100696064
	.word	instructionsBGTiles
	.word	instructionsBGMap
	.size	initInstructions, .-initInstructions
	.align	2
	.global	doGame
	.syntax unified
	.arm
	.type	doGame, %function
doGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L85
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L32
	ldr	r3, .L85+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L85+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L32:
	ldr	r4, .L85+12
	ldr	r0, [r4, #12]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L85+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L85+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L33
	ldr	r3, .L85+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L33
	ldr	r3, [r4, #16]
	cmp	r3, #0
	ble	.L78
.L76:
	ldr	r3, [r4, #24]
	cmp	r3, #0
	bne	.L40
.L39:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L85+24
.L77:
	ldr	r1, .L85+28
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	mov	lr, pc
	bx	r1
	b	.L42
.L78:
	ldr	r5, .L85+32
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L85+36
	mov	r3, #512
	ldr	ip, .L85+40
	add	r1, r1, #2
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L38
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L85+36
	mov	r3, #512
	ldr	r6, .L85+40
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L38
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L85+36
	ldr	r0, [r5]
	add	r1, r1, #2
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L38
.L33:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bgt	.L76
	ldr	r3, [r4, #28]
	cmp	r3, #0
	bne	.L79
.L42:
	ldr	r3, .L85+44
	mov	lr, pc
	bx	r3
	ldr	r3, .L85+48
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r5, .L85+52
	ldr	r2, [r4, #44]
	mov	r3, #10
	mov	r1, #16
	mov	r0, #196
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	ldrb	r5, [r4, #48]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L80
	cmp	r5, #3
	beq	.L81
	mov	r0, #4
	ldr	r3, .L85+56
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L85+60
	mov	lr, pc
	bx	r3
.L44:
	ldr	r3, [r4, #52]
	cmp	r3, #59
	ldr	r1, [r4, #56]
	ldr	r2, [r4, #20]
	beq	.L82
.L46:
	cmp	r2, #0
	ble	.L47
	ldr	ip, [r4, #60]
	rsb	r0, r2, #100
	cmp	r0, ip
	ldrle	r0, [r4, #44]
	addle	r0, r0, #1
	strle	r0, [r4, #44]
	movle	r0, #0
	strle	r0, [r4, #60]
	cmp	r2, #99
	movgt	r0, #100
	movgt	r2, r0
	strgt	r0, [r4, #20]
.L57:
	ldr	r0, [r4, #64]
	cmp	r0, r2
	addlt	r2, r0, #1
	blt	.L51
	subgt	r2, r0, #1
.L51:
	cmp	r1, #0
	str	r2, [r4, #64]
	blt	.L83
	ldr	r0, .L85+64
	add	r3, r3, #1
	smull	r2, r0, r3, r0
	ldr	r2, [r4, #12]
	ldr	r1, [r4, #60]
	adds	r2, r2, #1
	and	r2, r2, #1
	ldr	ip, .L85+68
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #12]
	smull	r2, ip, r1, ip
	asr	r2, r1, #31
	rsb	r2, r2, ip, asr #5
	add	r2, r2, r2, lsl #2
	add	r2, r2, r2, lsl #2
	add	r0, r0, r3
	sub	r1, r1, r2, lsl #2
	asr	r2, r3, #31
	ldr	ip, [r4, #16]
	rsb	r2, r2, r0, asr #5
	rsb	r2, r2, r2, lsl #4
	cmp	ip, #0
	sub	r3, r3, r2, lsl #2
	str	r3, [r4, #52]
	subgt	ip, ip, #1
	ldr	r3, .L85+72
	str	r1, [r4, #60]
	strgt	ip, [r4, #16]
	mov	lr, pc
	bx	r3
	ldr	r4, .L85+76
	mov	r3, #512
	mov	r2, #117440512
	ldr	r1, .L85+80
	mov	r0, #3
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L85+84
	ldr	r2, .L85+88
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
.L31:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L38:
	ldr	r3, [r5, #4]
	ldr	r1, .L85+92
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L85+96
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	ldr	r3, [r4, #20]
	beq	.L84
	mov	r2, #1
	mov	r1, #60
	sub	r3, r3, #25
	str	r3, [r4, #20]
	str	r2, [r4, #24]
	str	r2, [r4, #28]
	str	r1, [r4, #16]
.L40:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L85+24
	b	.L77
.L47:
	mov	r0, #0
	mov	r2, r0
	str	r0, [r4, #20]
	b	.L57
.L82:
	sub	r1, r1, #1
	cmp	r2, #0
	str	r1, [r4, #56]
	ble	.L47
	sub	r2, r2, #1
	str	r2, [r4, #20]
	b	.L46
.L81:
	mov	r0, r5
	ldr	r3, .L85+56
	mov	lr, pc
	bx	r3
	mov	r0, r5
	ldr	r3, .L85+60
	mov	lr, pc
	bx	r3
	b	.L44
.L80:
	mov	r0, #2
	ldr	r3, .L85+56
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L85+60
	mov	lr, pc
	bx	r3
	b	.L44
.L83:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L85+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L85+84
	str	lr, [r2]
	ldr	r2, .L85+88
	ldr	r3, .L85+100
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #48]
	beq	.L31
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #44]
	strb	r3, [r4, #48]
	strne	r2, [r4, #68]
	b	.L31
.L79:
	mov	r0, #0
	add	r1, r4, #32
	ldm	r1, {r1, r2}
	ldr	r3, .L85+24
	strh	r1, [r3, #34]	@ movhi
	ldr	r1, [r4, #40]
	strh	r2, [r3, #44]	@ movhi
	strh	r1, [r3, #46]	@ movhi
	ldr	r2, .L85+28
	str	r0, [r4, #28]
	mov	lr, pc
	bx	r2
	b	.L42
.L84:
	add	r3, r3, #50
	ldr	r2, .L85+104
	str	r3, [r4, #20]
	mov	lr, pc
	bx	r2
	mov	r1, #0
	mov	r2, #1
	mov	r3, #60
	str	r1, [r4, #24]
	str	r2, [r4, #28]
	str	r3, [r4, #16]
	b	.L39
.L86:
	.align	2
.L85:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateUI
	.word	83886592
	.word	drawGuessFeedback
	.word	player
	.word	gameCollisionMapBitmap
	.word	colorAt
	.word	drawPlayer
	.word	drawUI
	.word	drawNumberSprites
	.word	drawHouses
	.word	drawCorrectHouse
	.word	-2004318071
	.word	1374389535
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	hOff
	.word	vOff
	.word	715827883
	.word	correctHouse
	.word	hideSprites
	.word	chooseCorrectHouse
	.size	doGame, .-doGame
	.align	2
	.global	doPause
	.syntax unified
	.arm
	.type	doPause, %function
doPause:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L93
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L88
	ldr	r3, .L93+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L88
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L93+8
	ldr	r2, .L93+12
	ldr	r0, .L93+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L88:
	ldr	r3, .L93+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L93+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L93+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L94:
	.align	2
.L93:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	shadowOAM
	.word	waitForVBlank
	.word	DMANow
	.size	doPause, .-doPause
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
	ldr	r4, .L97
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L97+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L97+8
	ldr	r1, .L97+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L97+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L97+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L97+24
	mov	r1, #90
	ldr	r2, [r3, #68]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L97+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L97+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L97+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L98:
	.align	2
.L97:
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
	ldr	r4, .L109
	ldr	r3, .L109+4
	sub	sp, sp, #8
	strh	r1, [r2]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, r6
	str	r6, [r4, #72]
	str	r6, [r4, #76]
	str	r6, [r4, #80]
	str	r6, [r4, #84]
	beq	.L106
	cmp	r3, #2
	beq	.L107
	cmp	r3, #4
	mov	r2, #83886080
	mov	r3, #256
	beq	.L108
	ldr	r5, .L109+8
	mov	r0, #3
	ldr	r1, .L109+12
	mov	lr, pc
	bx	r5
	mov	r3, #608
	mov	r0, #3
	ldr	r2, .L109+16
	ldr	r1, .L109+20
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L109+24
	mov	r0, #3
	mov	lr, pc
	bx	r5
	mov	r2, #3
	ldr	r3, .L109+28
	ldr	r1, .L109+32
	str	r2, [r4, #76]
	str	r1, [r4, #92]
	str	r6, [r4, #80]
	str	r3, [r4, #88]
.L101:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L109+36
	ldr	r1, .L109+40
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L109+44
	ldr	r1, .L109+48
	mov	lr, pc
	bx	r5
	mov	ip, #67108864
	mov	lr, #8
	mov	r1, #2
	ldr	r2, [r4, #88]
	ldr	r0, .L109+52
	strh	lr, [ip, #8]	@ movhi
	ldr	r2, [r2]
	str	r0, [sp, #4]
	ldr	r0, [r4, #92]
	ldr	r0, [r0]
	mov	r3, #17
	str	r0, [sp]
	ldr	r6, .L109+56
	mov	r0, r1
	mov	lr, pc
	bx	r6
	ldr	r3, [r4, #72]
	ldr	r2, .L109+60
	add	r3, r3, #1
	str	r3, [r4, #72]
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L109+64
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L106:
	ldr	r5, .L109+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L109+68
	mov	lr, pc
	bx	r5
	mov	r3, #688
	mov	r0, #3
	ldr	r2, .L109+16
	ldr	r1, .L109+72
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L109+52
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L109+76
	ldr	r0, .L109+80
.L105:
	str	r2, [r4, #76]
	str	r3, [r4, #80]
	ldr	r2, .L109+84
	ldr	r3, .L109+88
	str	r0, [r4, #92]
	str	r1, [r4, #88]
	str	r2, [r4, #96]
	str	r3, [r4, #100]
	b	.L101
.L108:
	ldr	r5, .L109+8
	mov	r0, #3
	ldr	r1, .L109+92
	mov	lr, pc
	bx	r5
	mov	r3, #608
	mov	r0, #3
	ldr	r2, .L109+16
	ldr	r1, .L109+96
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L109+100
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L109+104
	ldr	r0, .L109+108
	str	r2, [r4, #76]
	str	r3, [r4, #80]
	ldr	r2, .L109+112
	ldr	r3, .L109+116
	str	r0, [r4, #92]
	str	r1, [r4, #88]
	str	r2, [r4, #96]
	str	r3, [r4, #100]
	b	.L101
.L107:
	ldr	r5, .L109+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L109+120
	mov	lr, pc
	bx	r5
	mov	r3, #608
	mov	r0, #3
	ldr	r2, .L109+16
	ldr	r1, .L109+124
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L109+128
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L109+132
	ldr	r0, .L109+136
	b	.L105
.L110:
	.align	2
.L109:
	.word	.LANCHOR0
	.word	hideSprites
	.word	DMANow
	.word	endingPal
	.word	100696064
	.word	endingTiles
	.word	endingMap
	.word	endingDialogue
	.word	endingDialogueSizes
	.word	83886592
	.word	menuSpritesheetPal
	.word	100728832
	.word	menuSpritesheetTiles
	.word	openingMap
	.word	drawDialogue
	.word	waitForVBlank
	.word	shadowOAM
	.word	openingPal
	.word	openingTiles
	.word	openingDialogue
	.word	openingDialogueSizes
	.word	menu1Options
	.word	menu1OptionSizes
	.word	menu2Pal
	.word	menu2Tiles
	.word	menu2Map
	.word	menu2Dialogue
	.word	menu2DialogueSizes
	.word	menu2Options
	.word	menu2OptionSizes
	.word	menu1Pal
	.word	menu1Tiles
	.word	menu1Map
	.word	menu1Dialogue
	.word	menu1DialogueSizes
	.size	initMenu, .-initMenu
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"                                                   "
	.ascii	"                                                   "
	.ascii	"                                                   "
	.ascii	"                                  \000"
	.text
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
	ldr	r3, .L170
	ldrh	r3, [r3]
	ldr	r4, .L170+4
	tst	r3, #16
	ldr	r1, [r4, #72]
	ldr	r0, [r4, #76]
	sub	sp, sp, #8
	beq	.L112
	ldr	r2, .L170+8
	ldrh	ip, [r2]
	tst	ip, #16
	bne	.L112
	cmp	r1, r0
	blt	.L167
	ldr	r2, [r4, #80]
	cmp	r2, #0
	beq	.L112
	ldr	r2, [r4, #84]
	cmp	r2, #0
	moveq	r2, #1
	streq	r2, [r4, #84]
.L112:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L117
	ldr	r2, .L170+8
.L114:
	ldrh	r2, [r2]
	ands	ip, r2, #32
	bne	.L117
	cmp	r1, r0
	blt	.L118
	ldr	lr, [r4, #80]
	cmp	lr, #0
	beq	.L119
	ldr	lr, [r4, #84]
	cmp	lr, #1
	beq	.L168
	cmp	r3, #0
	beq	.L122
.L121:
	tst	r2, #8
	beq	.L132
.L128:
	ldr	lr, [r4, #80]
.L127:
	cmp	lr, #0
	bne	.L122
.L129:
	ldr	r3, .L170+12
	mov	lr, pc
	bx	r3
	ldr	r4, .L170+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L170+20
	mov	lr, pc
	bx	r4
.L111:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L117:
	cmp	r3, #0
	beq	.L123
	ldr	r2, .L170+8
.L115:
	ldrh	r3, [r2]
	tst	r3, #8
	bne	.L123
.L132:
	cmp	r1, r0
	blt	.L131
.L124:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L133
	cmp	r3, #2
	beq	.L134
	cmp	r3, #4
	bne	.L169
	mov	r3, #5
	b	.L126
.L119:
	cmp	r3, #0
	beq	.L129
	tst	r2, #8
	beq	.L124
.L123:
	cmp	r1, r0
	blt	.L129
	b	.L128
.L167:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L114
	cmp	r3, #0
	bne	.L115
	b	.L129
.L118:
	cmp	r3, #0
	beq	.L129
	tst	r2, #8
	bne	.L129
.L131:
	mov	r1, #2
	mov	r0, #187
	ldr	r5, .L170+24
	mov	r3, #17
	ldr	r2, .L170+28
	str	r0, [sp]
	ldr	r6, .L170+32
	mov	r0, r1
	str	r5, [sp, #4]
	mov	lr, pc
	bx	r6
	mov	r1, #2
	ldr	r0, [r4, #72]
	ldr	r2, [r4, #88]
	ldr	r2, [r2, r0, lsl #2]
	str	r5, [sp, #4]
	ldr	ip, [r4, #92]
	ldr	r0, [ip, r0, lsl #2]
	mov	r3, #17
	str	r0, [sp]
	mov	r0, r1
	mov	lr, pc
	bx	r6
	ldr	r3, [r4, #72]
	ldr	r2, [r4, #76]
	add	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #72]
	blt	.L111
	ldr	r3, [r4, #80]
	cmp	r3, #0
	beq	.L111
	add	r2, r4, #96
	ldm	r2, {r2, r3}
	ldr	r2, [r2]
	str	r5, [sp, #4]
	ldr	r3, [r3]
	mov	r1, #16
	str	r3, [sp]
	mov	r0, #5
	mov	r3, #12
	mov	lr, pc
	bx	r6
	add	r2, r4, #96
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
	b	.L111
.L168:
	cmp	r3, #0
	str	ip, [r4, #84]
	bne	.L121
.L122:
	ldr	r0, [r4, #84]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L170+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L129
.L133:
	mov	r3, #1
.L126:
	mov	r2, #0
	ldr	ip, .L170+40
	strb	r3, [r4, #48]
	add	r3, ip, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	lr, [r4, #80]
	stm	ip, {r0, r1, r2, r3}
	b	.L127
.L169:
	mov	r2, #0
	ldr	ip, .L170+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L111
.L134:
	mov	r3, #3
	b	.L126
.L171:
	.align	2
.L170:
	.word	oldButtons
	.word	.LANCHOR0
	.word	buttons
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	openingMap
	.word	.LC1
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
	ldr	r3, .L188
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L182
	ldr	r3, .L188+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L182
	str	lr, [sp, #-4]!
	ldr	lr, .L188+8
	ldr	r1, .L188+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L172
	ldr	r3, .L188+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L188+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L172:
	ldr	lr, [sp], #4
	bx	lr
.L182:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L188+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L188+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L189:
	.align	2
.L188:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doInstructions, .-doInstructions
	.align	2
	.global	doWin
	.syntax unified
	.arm
	.type	doWin, %function
doWin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L199
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L199+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L199+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L199+12
	strb	ip, [r3, #48]
	str	ip, [r3, #44]
	ldr	lr, [sp], #4
	bx	lr
.L200:
	.align	2
.L199:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doWin, .-doWin
	.align	2
	.global	initGame
	.syntax unified
	.arm
	.type	initGame, %function
initGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, .L210
	ldr	r3, [r4]
	cmp	r3, #0
	sub	sp, sp, #20
	beq	.L207
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L207:
	ldr	r3, .L210+4
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L208
	cmp	r0, #3
	beq	.L209
	ldr	ip, .L210+8
	mov	r0, #3
	ldr	r1, .L210+12
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L210+16
	ldr	r1, .L210+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L210+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L210+28
	ldr	r1, .L210+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L210+36
	ldr	r1, .L210+40
	mov	lr, pc
	bx	r5
.L204:
	mov	r5, #60
	mov	ip, #36
	mov	r1, #0
	mov	r3, #67108864
	mov	r0, #52
	mov	lr, #4352
	ldr	r2, .L210+28
	str	r5, [r4, #56]
	ldrh	r5, [r2, #34]
	str	r5, [r4, #32]
	ldrh	r5, [r2, #44]
	str	r5, [r4, #36]
	ldr	r5, .L210+44
	ldrh	r2, [r2, #46]
	str	r1, [r4, #20]
	str	ip, [r5]
	str	r1, [r4, #64]
	str	r1, [r4, #28]
	ldr	r5, .L210+48
	ldr	r1, .L210+52
	str	r0, [r5]
	strh	lr, [r3]	@ movhi
	strh	r1, [r3, #8]	@ movhi
	str	r2, [r4, #40]
	strh	ip, [r3, #16]	@ movhi
	ldr	r2, .L210+56
	strh	r0, [r3, #18]	@ movhi
	mov	lr, pc
	bx	r2
	ldr	r3, .L210+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L210+64
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r2, [r4, #44]
	mov	r3, #10
	str	ip, [sp]
	mov	r1, #16
	mov	r0, #196
	ldr	ip, .L210+68
	mov	lr, pc
	bx	ip
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L209:
	ldr	r5, .L210+8
	ldr	r1, .L210+72
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #400
	ldr	r2, .L210+16
	ldr	r1, .L210+76
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L210+80
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #256
	ldr	r2, .L210+28
	ldr	r1, .L210+84
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	ldr	r2, .L210+36
	ldr	r1, .L210+88
	ldr	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	b	.L204
.L208:
	ldr	ip, .L210+8
	mov	r0, #3
	ldr	r1, .L210+92
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L210+16
	ldr	r1, .L210+96
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L210+100
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L210+28
	ldr	r1, .L210+104
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L210+36
	ldr	r1, .L210+108
	mov	lr, pc
	bx	r5
	b	.L204
.L211:
	.align	2
.L210:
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
	.word	hOff
	.word	vOff
	.word	-16376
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
	.global	driveStates
	.syntax unified
	.arm
	.type	driveStates, %function
driveStates:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L222
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L221
.L218:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L221:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L218
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L222
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L223:
	.align	2
.L222:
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
	.type	playerDelay, %object
	.size	playerDelay, 4
playerDelay:
	.space	4
	.type	immunityDelay, %object
	.size	immunityDelay, 4
immunityDelay:
	.space	4
	.type	multiplier, %object
	.size	multiplier, 4
multiplier:
	.space	4
	.type	immunityColor, %object
	.size	immunityColor, 4
immunityColor:
	.space	4
	.type	immunityActive, %object
	.size	immunityActive, 4
immunityActive:
	.space	4
	.type	originalColors, %object
	.size	originalColors, 12
originalColors:
	.space	12
	.type	score, %object
	.size	score, 4
score:
	.space	4
	.type	current_progress, %object
	.size	current_progress, 1
current_progress:
	.space	1
	.space	3
	.type	timerDelay, %object
	.size	timerDelay, 4
timerDelay:
	.space	4
	.type	timer, %object
	.size	timer, 4
timer:
	.space	4
	.type	scoreDelay, %object
	.size	scoreDelay, 4
scoreDelay:
	.space	4
	.type	displayMult, %object
	.size	displayMult, 4
displayMult:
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
