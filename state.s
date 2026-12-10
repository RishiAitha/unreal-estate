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
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"score: %d, mult: %d\000"
	.text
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
	ldr	r5, .L71
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L32
	ldr	r3, .L71+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L71+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L32:
	ldr	r4, .L71+12
	ldr	r0, [r4, #12]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L71+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L71+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L34
	ldr	r3, .L71+4
	ldrh	r3, [r3]
	tst	r3, #1
	beq	.L66
.L34:
	ldr	r3, .L71+24
	mov	lr, pc
	bx	r3
	ldr	r3, .L71+28
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r5, .L71+32
	ldr	r2, [r4, #24]
	mov	r3, #6
	mov	r1, #0
	mov	r0, #192
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	mov	ip, #5
	ldr	r2, [r4, #28]
	mov	r3, #10
	mov	r1, #8
	mov	r0, #192
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	ldrb	r5, [r4, #32]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L67
	cmp	r5, #3
	beq	.L68
	mov	r0, #4
	ldr	r3, .L71+36
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L71+40
	mov	lr, pc
	bx	r3
.L42:
	ldr	r3, [r4, #36]
	cmp	r3, #59
	bne	.L44
	add	r2, r4, #20
	ldm	r2, {r2, r3}
	sub	r3, r3, #1
	cmp	r2, #0
	str	r3, [r4, #24]
	subgt	r2, r2, #1
	ldr	r1, [r4, #28]
	ldr	r0, .L71+44
	ldr	r3, .L71+48
	strgt	r2, [r4, #20]
	mov	lr, pc
	bx	r3
.L44:
	ldr	r3, [r4, #20]
	cmp	r3, #0
	movle	r3, #0
	strle	r3, [r4, #20]
	ble	.L54
	ldr	r2, [r4, #40]
	rsb	r1, r3, #100
	cmp	r1, r2
	movle	r1, #0
	ldrle	r2, [r4, #28]
	addle	r2, r2, #1
	strle	r2, [r4, #28]
	strle	r1, [r4, #40]
	cmp	r3, #99
	movgt	r3, #100
	strgt	r3, [r4, #20]
.L54:
	ldr	r3, [r4, #24]
	cmp	r3, #0
	blt	.L69
	ldr	r2, [r4, #36]
	ldr	r0, .L71+52
	add	r2, r2, #1
	smull	r3, r0, r2, r0
	ldr	r3, [r4, #12]
	ldr	r1, [r4, #40]
	adds	r3, r3, #1
	and	r3, r3, #1
	ldr	ip, .L71+56
	rsbmi	r3, r3, #0
	add	r1, r1, #1
	str	r3, [r4, #12]
	smull	r3, ip, r1, ip
	asr	r3, r1, #31
	rsb	r3, r3, ip, asr #5
	add	r3, r3, r3, lsl #2
	add	r3, r3, r3, lsl #2
	ldr	ip, [r4, #16]
	add	r0, r0, r2
	sub	r1, r1, r3, lsl #2
	asr	r3, r2, #31
	rsb	r3, r3, r0, asr #5
	cmp	ip, #0
	rsb	r3, r3, r3, lsl #4
	sub	r2, r2, r3, lsl #2
	subgt	ip, ip, #1
	ldr	r3, .L71+60
	str	r1, [r4, #40]
	str	r2, [r4, #36]
	strgt	ip, [r4, #16]
	mov	lr, pc
	bx	r3
	ldr	r4, .L71+64
	mov	r3, #512
	mov	r2, #117440512
	ldr	r1, .L71+68
	mov	r0, #3
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L71+72
	ldr	r2, .L71+76
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
.L31:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L66:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bgt	.L34
	ldr	r5, .L71+80
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L71+84
	mov	r3, #512
	ldr	ip, .L71+88
	add	r1, r1, #1
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	bne	.L36
.L39:
	ldr	r3, [r5, #4]
	ldr	r1, .L71+92
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L71+96
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	ldr	r3, [r4, #20]
	subne	r3, r3, #25
	strne	r3, [r4, #20]
	beq	.L70
.L40:
	mov	r3, #300
	str	r3, [r4, #16]
	b	.L34
.L68:
	mov	r0, r5
	ldr	r3, .L71+36
	mov	lr, pc
	bx	r3
	mov	r0, r5
	ldr	r3, .L71+40
	mov	lr, pc
	bx	r3
	b	.L42
.L67:
	mov	r0, #2
	ldr	r3, .L71+36
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L71+40
	mov	lr, pc
	bx	r3
	b	.L42
.L69:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L71+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L71+72
	str	lr, [r2]
	ldr	r2, .L71+76
	ldr	r3, .L71+100
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #32]
	beq	.L31
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #28]
	strb	r3, [r4, #32]
	strne	r2, [r4, #44]
	b	.L31
.L36:
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L71+84
	mov	r3, #512
	ldr	r6, .L71+88
	add	r1, r1, #1
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L39
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L71+84
	ldr	r0, [r5]
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L34
	b	.L39
.L70:
	add	r3, r3, #50
	ldr	r2, .L71+104
	str	r3, [r4, #20]
	mov	lr, pc
	bx	r2
	b	.L40
.L72:
	.align	2
.L71:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateUI
	.word	drawPlayer
	.word	drawUI
	.word	drawNumberSprites
	.word	drawHouses
	.word	drawCorrectHouse
	.word	.LC0
	.word	mgba_printf
	.word	-2004318071
	.word	1374389535
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	hOff
	.word	vOff
	.word	player
	.word	gameCollisionMapBitmap
	.word	colorAt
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
	ldr	r3, .L79
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L74
	ldr	r3, .L79+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L74
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L79+8
	ldr	r2, .L79+12
	ldr	r0, .L79+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L74:
	ldr	r3, .L79+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L79+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L79+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L80:
	.align	2
.L79:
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
	ldr	r3, .L83
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L83+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L83+8
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L83+12
	ldr	r1, .L83+16
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r1, .L83+20
	mov	r3, #1024
	mov	r2, #100663296
	mov	lr, pc
	bx	r4
	mov	r2, #8
	ldr	r3, .L83+24
	strh	r2, [r5, #8]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L83+28
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L84:
	.align	2
.L83:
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
	ldr	r4, .L87
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L87+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L87+8
	ldr	r1, .L87+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L87+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L87+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L87+24
	mov	r1, #90
	ldr	r2, [r3, #44]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L87+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L87+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L87+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L88:
	.align	2
.L87:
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
	ldr	r3, .L105
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L99
	ldr	r3, .L105+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L99
	str	lr, [sp, #-4]!
	ldr	lr, .L105+8
	ldr	r1, .L105+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L89
	ldr	r3, .L105+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L105+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L89:
	ldr	lr, [sp], #4
	bx	lr
.L99:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L105+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L105+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L106:
	.align	2
.L105:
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
	ldr	r3, .L118
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L118+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bxne	lr
	ldr	r2, .L118+8
	ldrb	r1, [r2, #32]	@ zero_extendqisi2
	cmp	r1, #0
	bne	.L116
	mov	r3, #1
.L109:
	mov	r1, #0
	ldr	ip, .L118+12
	strb	r3, [r2, #32]
	str	r1, [r2]
	add	r3, ip, #48
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L116:
	cmp	r1, #2
	beq	.L111
	cmp	r1, #4
	moveq	r3, #5
	beq	.L109
.L117:
	ldr	ip, .L118+12
	str	r3, [r2]
	add	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L111:
	mov	r3, #3
	b	.L109
.L119:
	.align	2
.L118:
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
	ldr	r3, .L129
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L129+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L129+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L129+12
	strb	ip, [r3, #32]
	str	ip, [r3, #28]
	ldr	lr, [sp], #4
	bx	lr
.L130:
	.align	2
.L129:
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
	ldr	r4, .L140
	ldr	r3, [r4]
	cmp	r3, #0
	sub	sp, sp, #20
	beq	.L137
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L137:
	ldr	r3, .L140+4
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #32]	@ zero_extendqisi2
	cmp	r0, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L138
	cmp	r0, #3
	beq	.L139
	ldr	ip, .L140+8
	mov	r0, #3
	ldr	r1, .L140+12
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L140+16
	ldr	r1, .L140+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L140+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L140+28
	ldr	r1, .L140+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L140+36
	ldr	r1, .L140+40
	mov	lr, pc
	bx	r5
.L134:
	mov	r0, #36
	ldr	r1, .L140+44
	str	r0, [r1]
	mov	r1, #15
	mov	r3, #67108864
	mov	r2, #52
	mov	ip, #4352
	str	r1, [r4, #24]
	mov	r1, #0
	ldr	lr, .L140+48
	str	r2, [lr]
	strh	ip, [r3]	@ movhi
	ldr	ip, .L140+52
	strh	ip, [r3, #8]	@ movhi
	strh	r0, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	ldr	r0, .L140+56
	str	r1, [r4, #20]
	mov	lr, pc
	bx	r0
	ldr	r3, .L140+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L140+64
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r5, .L140+68
	str	ip, [sp]
	mov	r3, #10
	mov	r2, #6
	mov	r0, #192
	mov	r1, #0
	mov	lr, pc
	bx	r5
	mov	ip, #5
	ldr	r2, [r4, #28]
	mov	r3, #10
	mov	r1, #8
	mov	r0, #192
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L139:
	ldr	r5, .L140+8
	ldr	r1, .L140+72
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #400
	ldr	r2, .L140+16
	ldr	r1, .L140+76
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L140+80
	mov	lr, pc
	bx	r5
	ldr	r0, [sp, #12]
	mov	r3, #256
	ldr	r2, .L140+28
	ldr	r1, .L140+84
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	ldr	r2, .L140+36
	ldr	r1, .L140+88
	ldr	r0, [sp, #12]
	mov	lr, pc
	bx	r5
	b	.L134
.L138:
	ldr	ip, .L140+8
	mov	r0, #3
	ldr	r1, .L140+92
	mov	r5, ip
	mov	lr, pc
	bx	ip
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L140+16
	ldr	r1, .L140+96
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L140+100
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L140+28
	ldr	r1, .L140+104
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L140+36
	ldr	r1, .L140+108
	mov	lr, pc
	bx	r5
	b	.L134
.L141:
	.align	2
.L140:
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
	ldr	r3, .L152
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L151
.L148:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L151:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L148
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L152
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L153:
	.align	2
.L152:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	bg1hOff
	.global	bgShiftDelay
	.global	immunityDelay
	.global	scoreDelay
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
	.type	immunityDelay, %object
	.size	immunityDelay, 4
immunityDelay:
	.space	4
	.type	multiplier, %object
	.size	multiplier, 4
multiplier:
	.space	4
	.type	timer, %object
	.size	timer, 4
timer:
	.space	4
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
	.type	scoreDelay, %object
	.size	scoreDelay, 4
scoreDelay:
	.space	4
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
