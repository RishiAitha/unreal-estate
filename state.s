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
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d, %d, %d, %d\000"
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
	ldr	r4, .L47
	ldrh	r3, [r4]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L15
	ldr	r3, .L47+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L47+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L15:
	ldr	r3, .L47+12
	mov	lr, pc
	bx	r3
	ldr	r3, .L47+16
	mov	lr, pc
	bx	r3
	ldrh	r3, [r4]
	tst	r3, #1
	beq	.L16
	ldr	r2, .L47+4
	ldrh	r2, [r2]
	tst	r2, #1
	beq	.L45
.L16:
	tst	r3, #2
	bne	.L40
.L44:
	ldr	r5, .L47+20
	ldr	r4, .L47+24
.L21:
	ldr	r3, .L47+28
	mov	lr, pc
	bx	r3
	ldr	r3, .L47+32
	mov	lr, pc
	bx	r3
	ldr	r3, .L47+36
	mov	lr, pc
	bx	r3
	ldr	r3, .L47+40
	mov	lr, pc
	bx	r3
	ldr	r3, .L47+44
	mov	lr, pc
	bx	r3
	ldr	r6, .L47+48
	mov	r3, #512
	mov	r2, #117440512
	ldr	r1, .L47+52
	mov	r0, #3
	mov	lr, pc
	bx	r6
	mov	r3, #67108864
	ldrh	r1, [r5]
	ldrh	r2, [r4]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
.L14:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L40:
	ldr	r3, .L47+4
	ldrh	r3, [r3]
	tst	r3, #2
	bne	.L44
	ldr	r3, .L47+56
	ldr	r2, [r3, #4]
	ldr	r4, .L47+24
	ldr	r5, .L47+20
	ldr	r3, [r3]
	str	r2, [sp]
	ldr	r0, .L47+60
	ldr	r2, [r4]
	ldr	r1, [r5]
	ldr	r6, .L47+64
	mov	lr, pc
	bx	r6
	b	.L21
.L45:
	ldr	r5, .L47+56
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r6, .L47+68
	mov	r3, #512
	ldr	r2, .L47+72
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L17
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L47+72
	mov	r3, #512
	add	r1, r1, #1
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L46
.L17:
	ldr	r3, [r5, #4]
	ldr	r1, .L47+76
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L47+80
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	beq	.L18
.L43:
	ldrh	r3, [r4]
	tst	r3, #2
	bne	.L40
	b	.L44
.L46:
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L47+72
	ldr	r0, [r5]
	add	r1, r1, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	bne	.L43
	b	.L17
.L18:
	ldr	r5, .L47+84
	ldr	r3, [r5]
	ldr	r2, .L47+88
	add	r3, r3, #1
	str	r3, [r5]
	mov	lr, pc
	bx	r2
	ldr	r3, [r5]
	cmp	r3, #10
	ble	.L43
	ldr	ip, .L47+8
	add	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r3, #0
	mov	r2, #67108864
	ldr	ip, .L47+20
	ldr	r0, .L47+24
	str	r3, [ip]
	str	r3, [r0]
	ldr	r1, .L47+92
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
	mov	lr, pc
	bx	r1
	b	.L14
.L48:
	.align	2
.L47:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR0
	.word	updatePlayer
	.word	updateUI
	.word	hOff
	.word	vOff
	.word	drawPlayer
	.word	drawHouses
	.word	drawUI
	.word	drawCorrectHouse
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	player
	.word	.LC0
	.word	mgba_printf
	.word	colorAt
	.word	gameCollisionMapBitmap
	.word	715827883
	.word	correctHouse
	.word	.LANCHOR1
	.word	chooseCorrectHouse
	.word	hideSprites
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
	ldr	r3, .L55
	ldrh	r3, [r3]
	tst	r3, #4
	push	{r4, lr}
	beq	.L50
	ldr	r3, .L55+4
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L50
	mov	r1, #1
	mov	lr, #512
	ldr	ip, .L55+8
	ldr	r2, .L55+12
	ldr	r0, .L55+16
	add	r3, ip, #48
	strh	lr, [r0]	@ movhi
	str	r1, [r2, #4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
.L50:
	ldr	r3, .L55+20
	mov	lr, pc
	bx	r3
	ldr	r4, .L55+24
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L55+16
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L56:
	.align	2
.L55:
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
	push	{r4, lr}
	mov	r3, #256
	ldr	r4, .L59
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L59+4
	mov	lr, pc
	bx	r4
	mov	r3, #272
	mov	r0, #3
	ldr	r2, .L59+8
	ldr	r1, .L59+12
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r2, #100663296
	ldr	r1, .L59+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L59+20
	mov	lr, pc
	bx	r3
	mov	r2, #67108864
	mov	r1, #8
	ldr	r3, .L59+24
	strh	r1, [r2, #8]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L59+28
	mov	lr, pc
	bx	r4
	pop	{r4, lr}
	bx	lr
.L60:
	.align	2
.L59:
	.word	DMANow
	.word	winBGPal
	.word	100696064
	.word	winBGTiles
	.word	winBGMap
	.word	hideSprites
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
	ldr	r3, .L77
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L71
	ldr	r3, .L77+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L71
	str	lr, [sp, #-4]!
	ldr	lr, .L77+8
	ldr	r1, .L77+12
	add	r2, lr, #48
	str	r3, [r1, #4]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L61
	ldr	r3, .L77+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L77+8
	addeq	r3, ip, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L61:
	ldr	lr, [sp], #4
	bx	lr
.L71:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L77+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L77+8
	addeq	r3, ip, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L78:
	.align	2
.L77:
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
	ldr	r3, .L95
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L89
	ldr	r3, .L95+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L89
	str	lr, [sp, #-4]!
	ldr	lr, .L95+8
	ldr	r1, .L95+12
	add	r2, lr, #48
	str	r3, [r1, #4]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L79
	ldr	r3, .L95+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L95+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L79:
	ldr	lr, [sp], #4
	bx	lr
.L89:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L95+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L95+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L96:
	.align	2
.L95:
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
	ldr	r3, .L102
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L102+4
	ldrh	r3, [r3]
	tst	r3, #8
	ldreq	ip, .L102+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L103:
	.align	2
.L102:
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
	ldr	r3, .L110
	ldr	r3, [r3, #4]
	cmp	r3, #0
	bxne	lr
	ldr	ip, .L110+4
	push	{r4, lr}
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L110+8
	mov	r4, ip
	mov	lr, pc
	bx	ip
	mov	r3, #48
	mov	r0, #3
	ldr	r2, .L110+12
	ldr	r1, .L110+16
	mov	lr, pc
	bx	r4
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L110+20
	mov	lr, pc
	bx	r4
	mov	r1, #36
	mov	r3, #67108864
	mov	r2, #52
	mov	r0, #4352
	ldr	ip, .L110+24
	ldr	lr, .L110+28
	str	r1, [ip]
	ldr	ip, .L110+32
	str	r2, [lr]
	strh	r0, [r3]	@ movhi
	strh	ip, [r3, #8]	@ movhi
	ldr	r0, .L110+36
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	mov	lr, pc
	bx	r0
	ldr	r3, .L110+40
	mov	lr, pc
	bx	r3
	ldr	r3, .L110+44
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L111:
	.align	2
.L110:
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
	ldr	r3, .L123
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L122
.L119:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L122:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L119
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L123
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L124:
	.align	2
.L123:
	.word	.LANCHOR0
	.size	driveStates, .-driveStates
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
	.type	score, %object
	.size	score, 4
score:
	.space	4
	.type	fromPause, %object
	.size	fromPause, 4
fromPause:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
