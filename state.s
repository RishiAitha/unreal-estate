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
	ldr	r4, .L25
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L25+4
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L25+8
	ldr	r2, .L25+12
	ldr	r1, .L25+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L25+20
	mov	lr, pc
	bx	r4
	mov	ip, #8
	mov	r3, #288
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L25+24
	ldr	r1, .L25+28
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L25+32
	ldr	r1, .L25+36
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #256
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L25+40
	ldr	r1, .L25+44
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L25+48
	ldr	r1, .L25+52
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L25+56
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L25+60
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L26:
	.align	2
.L25:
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
	ldr	r5, .L57
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L32
	ldr	r3, .L57+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L57+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L32:
	ldr	r4, .L57+12
	ldr	r0, [r4, #12]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L57+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L57+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L34
	ldr	r3, .L57+4
	ldrh	r3, [r3]
	tst	r3, #1
	beq	.L54
.L34:
	ldr	r3, .L57+24
	mov	lr, pc
	bx	r3
	ldr	r3, .L57+28
	mov	lr, pc
	bx	r3
	ldr	r3, .L57+32
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r2, [r4, #20]
	mov	r3, #6
	mov	r1, #0
	mov	r0, #192
	ldr	r5, .L57+36
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	mov	ip, #5
	ldr	r2, [r4, #16]
	mov	r3, #10
	mov	r1, #8
	mov	r0, #192
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	ldr	r3, .L57+40
	mov	lr, pc
	bx	r3
	add	r2, r4, #20
	ldm	r2, {r2, r3}
	cmp	r3, #59
	subeq	r2, r2, #1
	streq	r2, [r4, #20]
	cmp	r2, #0
	blt	.L55
	ldr	r2, .L57+44
	add	r3, r3, #1
	smull	r1, r0, r2, r3
	ldr	r2, [r4, #12]
	adds	r2, r2, #1
	and	r2, r2, #1
	rsbmi	r2, r2, #0
	asr	r1, r3, #31
	str	r2, [r4, #12]
	add	r2, r0, r3
	rsb	r2, r1, r2, asr #5
	rsb	r2, r2, r2, lsl #4
	sub	r3, r3, r2, lsl #2
	ldr	r2, .L57+48
	str	r3, [r4, #24]
	mov	lr, pc
	bx	r2
	ldr	r4, .L57+52
	mov	r3, #512
	mov	r2, #117440512
	ldr	r1, .L57+56
	mov	r0, #3
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L57+60
	ldr	r2, .L57+64
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
.L31:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L55:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L57+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L57+60
	str	lr, [r2]
	ldr	r2, .L57+64
	ldr	r3, .L57+68
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #28]
	beq	.L31
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #16]
	strb	r3, [r4, #28]
	strne	r2, [r4, #32]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L54:
	ldr	r5, .L57+72
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L57+76
	mov	r3, #512
	ldr	ip, .L57+80
	add	r1, r1, #1
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L38
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L57+76
	mov	r3, #512
	ldr	r6, .L57+80
	add	r1, r1, #1
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L56
.L38:
	ldr	r3, [r5, #4]
	ldr	r1, .L57+84
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L57+88
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	bne	.L34
	ldr	r3, [r4, #16]
	ldr	r2, .L57+92
	add	r3, r3, #1
	str	r3, [r4, #16]
	mov	lr, pc
	bx	r2
	b	.L34
.L56:
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L57+76
	ldr	r0, [r5]
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L34
	b	.L38
.L58:
	.align	2
.L57:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateUI
	.word	drawPlayer
	.word	drawHouses
	.word	drawUI
	.word	drawNumberSprites
	.word	drawCorrectHouse
	.word	-2004318071
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	hOff
	.word	vOff
	.word	hideSprites
	.word	player
	.word	gameCollisionMapBitmap
	.word	colorAt
	.word	715827883
	.word	correctHouse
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
	ldr	r3, .L65
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L60
	ldr	r3, .L65+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L60
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L65+8
	ldr	r2, .L65+12
	ldr	r0, .L65+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L60:
	ldr	r3, .L65+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L65+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L65+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L66:
	.align	2
.L65:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	shadowOAM
	.word	waitForVBlank
	.word	DMANow
	.size	doPause, .-doPause
	.align	2
	.global	initMenu
	.syntax unified
	.arm
	.type	initMenu, %function
initMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r2, #4352
	mov	r5, #67108864
	ldr	r3, .L69
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L69+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L69+8
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L69+12
	ldr	r1, .L69+16
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r1, .L69+20
	mov	r3, #1024
	mov	r2, #100663296
	mov	lr, pc
	bx	r4
	mov	r2, #8
	ldr	r3, .L69+24
	strh	r2, [r5, #8]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L69+28
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L70:
	.align	2
.L69:
	.word	hideSprites
	.word	DMANow
	.word	instructionsBGPal
	.word	100696064
	.word	instructionsBGTiles
	.word	instructionsBGMap
	.word	waitForVBlank
	.word	shadowOAM
	.size	initMenu, .-initMenu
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
	ldr	r4, .L73
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L73+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L73+8
	ldr	r1, .L73+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L73+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L73+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L73+24
	mov	r1, #90
	ldr	r2, [r3, #32]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L73+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L73+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L73+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L74:
	.align	2
.L73:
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
	.global	doInstructions
	.syntax unified
	.arm
	.type	doInstructions, %function
doInstructions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L91
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L85
	ldr	r3, .L91+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L85
	str	lr, [sp, #-4]!
	ldr	lr, .L91+8
	ldr	r1, .L91+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L75
	ldr	r3, .L91+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L91+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L75:
	ldr	lr, [sp], #4
	bx	lr
.L85:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L91+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L91+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L92:
	.align	2
.L91:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doInstructions, .-doInstructions
	.align	2
	.global	doMenu
	.syntax unified
	.arm
	.type	doMenu, %function
doMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L104
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L104+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bxne	lr
	ldr	r2, .L104+8
	ldrb	r1, [r2, #28]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L102
	mov	r3, #1
.L95:
	mov	r1, #0
	ldr	ip, .L104+12
	strb	r3, [r2, #28]
	str	r1, [r2]
	add	r3, ip, #48
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L102:
	cmp	r1, #2
	beq	.L97
	cmp	r1, #4
	moveq	r3, #5
	beq	.L95
.L103:
	ldr	ip, .L104+12
	str	r3, [r2]
	add	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L97:
	mov	r3, #3
	b	.L95
.L105:
	.align	2
.L104:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR0
	.word	.LANCHOR1
	.size	doMenu, .-doMenu
	.align	2
	.global	doWin
	.syntax unified
	.arm
	.type	doWin, %function
doWin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L115
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L115+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L115+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L115+12
	strb	ip, [r3, #28]
	str	ip, [r3, #16]
	ldr	lr, [sp], #4
	bx	lr
.L116:
	.align	2
.L115:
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
	push	{r4, r5, r6, lr}
	ldr	r4, .L126
	ldr	r3, [r4]
	cmp	r3, #0
	sub	sp, sp, #16
	beq	.L123
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L123:
	ldr	r3, .L126+4
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #28]	@ zero_extendqisi2
	cmp	r0, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L124
	cmp	r0, #3
	beq	.L125
	ldr	ip, .L126+8
	mov	r0, #3
	ldr	r1, .L126+12
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L126+16
	ldr	r1, .L126+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L126+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L126+28
	ldr	r1, .L126+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L126+36
	ldr	r1, .L126+40
	mov	lr, pc
	bx	r5
.L120:
	mov	r0, #36
	mov	r2, #52
	mov	r3, #67108864
	mov	ip, #4352
	ldr	r1, .L126+44
	mov	r5, #5
	str	r0, [r1]
	mov	r1, #0
	ldr	lr, .L126+48
	str	r2, [lr]
	strh	ip, [r3]	@ movhi
	ldr	ip, .L126+52
	strh	ip, [r3, #8]	@ movhi
	strh	r0, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	ldr	r3, .L126+56
	str	r1, [r4, #16]
	str	r5, [r4, #20]
	mov	lr, pc
	bx	r3
	ldr	r3, .L126+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L126+64
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r6, .L126+68
	str	ip, [sp]
	mov	r3, #10
	mov	r2, #6
	mov	r0, #192
	mov	r1, #0
	mov	lr, pc
	bx	r6
	str	r5, [sp]
	mov	r3, #10
	mov	r1, #8
	mov	r0, #192
	ldr	r2, [r4, #16]
	mov	lr, pc
	bx	r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L125:
	ldr	r5, .L126+8
	ldr	r1, .L126+72
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #400
	ldr	r2, .L126+16
	ldr	r1, .L126+76
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L126+80
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #256
	ldr	r2, .L126+28
	ldr	r1, .L126+84
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	ldr	r2, .L126+36
	ldr	r1, .L126+88
	ldr	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	b	.L120
.L124:
	ldr	ip, .L126+8
	mov	r0, #3
	ldr	r1, .L126+92
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L126+16
	ldr	r1, .L126+96
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L126+100
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L126+28
	ldr	r1, .L126+104
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L126+36
	ldr	r1, .L126+108
	mov	lr, pc
	bx	r5
	b	.L120
.L127:
	.align	2
.L126:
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
	ldr	r3, .L138
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L137
.L134:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L137:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L134
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L138
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L139:
	.align	2
.L138:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	bg1hOff
	.global	bgShiftDelay
	.global	timerDelay
	.global	playerDelay
	.global	timer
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
	.type	score, %object
	.size	score, 4
score:
	.space	4
	.type	timer, %object
	.size	timer, 4
timer:
	.space	4
	.type	timerDelay, %object
	.size	timerDelay, 4
timerDelay:
	.space	4
	.type	current_progress, %object
	.size	current_progress, 1
current_progress:
	.space	1
	.space	3
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.type	multiplier, %object
	.size	multiplier, 4
multiplier:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
