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
	ldr	r3, .L3
	ldr	r0, .L3+4
	ldr	r1, .L3+8
	strh	r0, [r3]	@ movhi
	strh	r1, [r3, #2]	@ movhi
	strh	r2, [r3, #4]	@ movhi
	bx	lr
.L4:
	.align	2
.L3:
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
	push	{r4, lr}
	mov	r3, #256
	ldr	r4, .L8
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L8+4
	mov	lr, pc
	bx	r4
	mov	r3, #2128
	mov	r0, #3
	ldr	r2, .L8+8
	ldr	r1, .L8+12
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L8+16
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	mov	r2, #8
	pop	{r4, lr}
	strh	r2, [r3, #8]	@ movhi
	bx	lr
.L9:
	.align	2
.L8:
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
	push	{r4, lr}
	mov	r3, #256
	ldr	r4, .L12
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L12+4
	mov	lr, pc
	bx	r4
	mov	r3, #1520
	mov	r0, #3
	ldr	r2, .L12+8
	ldr	r1, .L12+12
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L12+16
	mov	lr, pc
	bx	r4
	mov	lr, #8
	mov	ip, #67108864
	mov	r3, #256
	strh	lr, [ip, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L12+20
	ldr	r1, .L12+24
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L12+28
	ldr	r1, .L12+32
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L12+36
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L12+40
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L13:
	.align	2
.L12:
	.word	DMANow
	.word	startBGPal
	.word	100696064
	.word	startBGTiles
	.word	startBGMap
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
	ldr	r5, .L38
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L15
	ldr	r3, .L38+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L38+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L15:
	ldr	r4, .L38+12
	ldr	r0, [r4]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L38+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L38+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L17
	ldr	r3, .L38+4
	ldrh	r3, [r3]
	tst	r3, #1
	beq	.L35
.L17:
	ldr	r3, .L38+24
	mov	lr, pc
	bx	r3
	ldr	r3, .L38+28
	mov	lr, pc
	bx	r3
	ldr	r3, .L38+32
	mov	lr, pc
	bx	r3
	mov	ip, #3
	ldr	r2, [r4, #8]
	mov	r3, #6
	mov	r1, #0
	mov	r0, #192
	ldr	r5, .L38+36
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	mov	ip, #5
	ldr	r2, [r4, #4]
	mov	r3, #10
	mov	r1, #8
	mov	r0, #192
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	ldr	r3, .L38+40
	mov	lr, pc
	bx	r3
	add	r2, r4, #8
	ldm	r2, {r2, r3}
	cmp	r3, #59
	subeq	r2, r2, #1
	streq	r2, [r4, #8]
	cmp	r2, #0
	blt	.L36
	ldr	r2, .L38+44
	add	r3, r3, #1
	smull	r1, r0, r2, r3
	ldr	r2, [r4]
	adds	r2, r2, #1
	and	r2, r2, #1
	rsbmi	r2, r2, #0
	asr	r1, r3, #31
	str	r2, [r4]
	add	r2, r0, r3
	rsb	r2, r1, r2, asr #5
	rsb	r2, r2, r2, lsl #4
	sub	r3, r3, r2, lsl #2
	ldr	r2, .L38+48
	str	r3, [r4, #12]
	mov	lr, pc
	bx	r2
	ldr	r4, .L38+52
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L38+56
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L38+60
	ldr	r2, .L38+64
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L36:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L38+8
	add	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L38+60
	str	lr, [r2]
	ldr	r2, .L38+64
	ldr	r3, .L38+68
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r3, [r4, #4]
	str	r3, [r4, #16]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L35:
	ldr	r5, .L38+72
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L38+76
	mov	r3, #512
	ldr	ip, .L38+80
	add	r1, r1, #1
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L21
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L38+76
	mov	r3, #512
	ldr	r6, .L38+80
	add	r1, r1, #1
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L37
.L21:
	ldr	r3, [r5, #4]
	ldr	r1, .L38+84
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L38+88
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	bne	.L17
	ldr	r3, [r4, #4]
	ldr	r2, .L38+92
	add	r3, r3, #1
	str	r3, [r4, #4]
	mov	lr, pc
	bx	r2
	b	.L17
.L37:
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L38+76
	ldr	r0, [r5]
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L17
	b	.L21
.L39:
	.align	2
.L38:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR0
	.word	.LANCHOR1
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
	ldr	r3, .L46
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L41
	ldr	r3, .L46+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L41
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L46+8
	ldr	r2, .L46+12
	ldr	r0, .L46+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2, #20]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L41:
	ldr	r3, .L46+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L46+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L46+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L47:
	.align	2
.L46:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR0
	.word	.LANCHOR1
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
	ldr	r4, .L50
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L50+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L50+8
	ldr	r1, .L50+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L50+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L50+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L50+24
	mov	r1, #90
	ldr	r2, [r3, #16]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L50+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L50+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L50+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L51:
	.align	2
.L50:
	.word	DMANow
	.word	winBGPal
	.word	100696064
	.word	winBGTiles
	.word	winBGMap
	.word	hideSprites
	.word	.LANCHOR1
	.word	drawNumberSprites
	.word	waitForVBlank
	.word	shadowOAM
	.size	initWin, .-initWin
	.align	2
	.global	doStart
	.syntax unified
	.arm
	.type	doStart, %function
doStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L68
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L62
	ldr	r3, .L68+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L62
	str	lr, [sp, #-4]!
	ldr	lr, .L68+8
	ldr	r1, .L68+12
	add	r2, lr, #48
	str	r3, [r1, #20]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L52
	ldr	r3, .L68+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L68+8
	addeq	r3, ip, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L52:
	ldr	lr, [sp], #4
	bx	lr
.L62:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L68+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L68+8
	addeq	r3, ip, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L69:
	.align	2
.L68:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR0
	.word	.LANCHOR1
	.size	doStart, .-doStart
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
	str	r3, [r1, #20]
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
	.word	.LANCHOR0
	.word	.LANCHOR1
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
	.word	.LANCHOR0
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
	ldr	r5, [r4, #20]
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
	mov	r3, #48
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
	str	ip, [r4, #8]
	ldr	ip, .L99+28
	str	r5, [r4, #4]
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
	ldr	r2, [r4, #4]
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
	.word	.LANCHOR1
	.word	DMANow
	.word	collisionBGPal
	.word	100696064
	.word	collisionBGTiles
	.word	collisionBGMap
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
	.word	.LANCHOR0
	.size	driveStates, .-driveStates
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
	.set	.LANCHOR0,. + 0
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
	.set	.LANCHOR1,. + 0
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
	.type	fromPause, %object
	.size	fromPause, 4
fromPause:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
