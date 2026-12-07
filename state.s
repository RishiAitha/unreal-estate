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
	addeq	r2, r4, #48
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
	.global	initMenu
	.syntax unified
	.arm
	.type	initMenu, %function
initMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	initMenu, .-initMenu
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
	mov	ip, #4352
	mov	r5, #67108864
	ldr	r4, .L26
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L26+4
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L26+8
	ldr	r1, .L26+12
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L26+16
	mov	lr, pc
	bx	r4
	mov	r3, #8
	strh	r3, [r5, #8]	@ movhi
	pop	{r4, r5, r6, lr}
	bx	lr
.L27:
	.align	2
.L26:
	.word	DMANow
	.word	instructionsBGPal
	.word	100696064
	.word	instructionsBGTiles
	.word	instructionsBGMap
	.size	initInstructions, .-initInstructions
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
	ldr	r4, .L30
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L30+4
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L30+8
	ldr	r2, .L30+12
	ldr	r1, .L30+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L30+20
	mov	lr, pc
	bx	r4
	mov	ip, #8
	mov	r3, #592
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L30+24
	ldr	r1, .L30+28
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L30+32
	ldr	r1, .L30+36
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #256
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L30+40
	ldr	r1, .L30+44
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L30+48
	ldr	r1, .L30+52
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L30+56
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L30+60
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L31:
	.align	2
.L30:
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
	.global	doGame
	.syntax unified
	.arm
	.type	doGame, %function
doGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L56
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L33
	ldr	r3, .L56+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L56+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L33:
	ldr	r4, .L56+12
	ldr	r0, [r4, #12]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L56+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L56+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L35
	ldr	r3, .L56+4
	ldrh	r3, [r3]
	tst	r3, #1
	beq	.L53
.L35:
	ldr	r3, .L56+24
	mov	lr, pc
	bx	r3
	ldr	r3, .L56+28
	mov	lr, pc
	bx	r3
	ldr	r3, .L56+32
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r2, [r4, #20]
	mov	r3, #6
	mov	r1, #0
	mov	r0, #192
	ldr	r5, .L56+36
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
	ldr	r3, .L56+40
	mov	lr, pc
	bx	r3
	add	r2, r4, #20
	ldm	r2, {r2, r3}
	cmp	r3, #59
	subeq	r2, r2, #1
	streq	r2, [r4, #20]
	cmp	r2, #0
	blt	.L54
	ldr	r2, .L56+44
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
	ldr	r2, .L56+48
	str	r3, [r4, #24]
	mov	lr, pc
	bx	r2
	ldr	r4, .L56+52
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L56+56
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L56+60
	ldr	r2, .L56+64
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L54:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L56+8
	add	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L56+60
	str	lr, [r2]
	ldr	r2, .L56+64
	ldr	r3, .L56+68
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r3, [r4, #16]
	str	r3, [r4, #28]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L53:
	ldr	r5, .L56+72
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L56+76
	mov	r3, #512
	ldr	ip, .L56+80
	add	r1, r1, #1
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L39
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L56+76
	mov	r3, #512
	ldr	r6, .L56+80
	add	r1, r1, #1
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L55
.L39:
	ldr	r3, [r5, #4]
	ldr	r1, .L56+84
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L56+88
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	bne	.L35
	ldr	r3, [r4, #16]
	ldr	r2, .L56+92
	add	r3, r3, #1
	str	r3, [r4, #16]
	mov	lr, pc
	bx	r2
	b	.L35
.L55:
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L56+76
	ldr	r0, [r5]
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L35
	b	.L39
.L57:
	.align	2
.L56:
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
	ldr	r3, .L64
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L59
	ldr	r3, .L64+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L59
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L64+8
	ldr	r2, .L64+12
	ldr	r0, .L64+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L59:
	ldr	r3, .L64+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L64+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L64+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L65:
	.align	2
.L64:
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
	ldr	r4, .L68
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L68+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L68+8
	ldr	r1, .L68+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L68+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L68+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L68+24
	mov	r1, #90
	ldr	r2, [r3, #28]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L68+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L68+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L68+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L69:
	.align	2
.L68:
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
	ldr	r3, .L86
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L80
	ldr	r3, .L86+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L80
	str	lr, [sp, #-4]!
	ldr	lr, .L86+8
	ldr	r1, .L86+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L70
	ldr	r3, .L86+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L86+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L70:
	ldr	lr, [sp], #4
	bx	lr
.L80:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L86+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L86+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L87:
	.align	2
.L86:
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
	@ link register save eliminated.
	ldr	r3, .L93
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L93+4
	ldrh	r3, [r3]
	tst	r3, #8
	ldreq	ip, .L93+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L94:
	.align	2
.L93:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.size	doWin, .-doWin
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
	ldr	r4, .L99
	ldr	r5, [r4]
	cmp	r5, #0
	sub	sp, sp, #8
	beq	.L98
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L98:
	ldr	ip, .L99+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L99+8
	mov	r6, ip
	mov	lr, pc
	bx	ip
	mov	r3, #240
	mov	r0, #3
	ldr	r2, .L99+12
	ldr	r1, .L99+16
	mov	lr, pc
	bx	r6
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L99+20
	mov	lr, pc
	bx	r6
	mov	r1, #36
	mov	ip, #60
	ldr	r0, .L99+24
	mov	r2, #52
	str	r1, [r0]
	mov	r3, #67108864
	mov	r0, #4352
	str	ip, [r4, #20]
	ldr	ip, .L99+28
	str	r5, [r4, #16]
	str	r2, [ip]
	strh	r0, [r3]	@ movhi
	ldr	r0, .L99+32
	strh	r0, [r3, #8]	@ movhi
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	ldr	r1, .L99+36
	mov	lr, pc
	bx	r1
	ldr	r3, .L99+40
	mov	lr, pc
	bx	r3
	ldr	r3, .L99+44
	mov	lr, pc
	bx	r3
	mov	ip, #3
	mov	r1, r5
	str	ip, [sp]
	ldr	r5, .L99+48
	mov	r3, #10
	mov	r2, #6
	mov	r0, #192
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
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L100:
	.align	2
.L99:
	.word	.LANCHOR0
	.word	DMANow
	.word	level1BGPal
	.word	100696064
	.word	level1BGTiles
	.word	level1BGMap
	.word	hOff
	.word	vOff
	.word	-16376
	.word	initializePlayer
	.word	initializeHouses
	.word	initializeUI
	.word	drawNumberSprites
	.size	initGame, .-initGame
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
	bx	lr
	.size	doMenu, .-doMenu
	.align	2
	.global	driveStates
	.syntax unified
	.arm
	.type	driveStates, %function
driveStates:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L112
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L111
.L108:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L111:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L108
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L112
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L113:
	.align	2
.L112:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	bg1hOff
	.global	bgShiftDelay
	.global	timerDelay
	.global	playerDelay
	.global	timer
	.global	highScore
	.global	score
	.global	fromPause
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
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
