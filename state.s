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
	ldr	r3, .L22
	push	{r4, lr}
	ldrh	lr, [r3]
	tst	lr, #8
	bne	.L18
	ldr	ip, .L22+4
.L2:
	tst	lr, #4
	beq	.L3
	ldr	r3, .L22+8
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	lr, .L22+12
	addeq	r3, lr, #32
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	lr, {r0, r1, r2, r3}
.L3:
	ldmib	ip, {r2, r3}
	cmp	r2, #2400
	moveq	r0, #1
	addeq	r3, r3, r0
	addne	r0, r2, #1
	streq	r3, [ip, #8]
	cmp	r3, #254
	movgt	r3, #0
	ldr	r1, [ip, #12]
	lslle	r2, r3, #16
	strgt	r3, [ip, #8]
	movgt	r2, r3
	lsrle	r2, r2, #16
	cmp	r1, #1200
	moveq	r1, #1
	ldr	r3, [ip, #16]
	addeq	r3, r3, r1
	streq	r3, [ip, #16]
	addne	r1, r1, #1
	cmp	r3, #254
	str	r0, [ip, #4]
	movgt	r0, #0
	strgt	r0, [ip, #16]
	movgt	r3, r0
	mov	r0, #67108864
	lslle	r3, r3, #16
	lsrle	r3, r3, #16
	str	r1, [ip, #12]
	pop	{r4, lr}
	strh	r2, [r0, #20]	@ movhi
	strh	r3, [r0, #24]	@ movhi
	bx	lr
.L18:
	ldr	r3, .L22+8
	ldrh	r3, [r3]
	ands	r3, r3, #8
	ldreq	r4, .L22+12
	ldr	ip, .L22+4
	addeq	r2, r4, #80
	streq	r3, [ip]
	ldmeq	r2, {r0, r1, r2, r3}
	stmeq	r4, {r0, r1, r2, r3}
	b	.L2
.L23:
	.align	2
.L22:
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
	mov	ip, #5888
	mov	r5, #67108864
	ldr	r4, .L26
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L26+4
	mov	lr, pc
	bx	r4
	mov	r3, #5632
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
	mov	ip, #8
	mov	r3, #848
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L26+20
	ldr	r1, .L26+24
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L26+28
	ldr	r1, .L26+32
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #272
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L26+36
	ldr	r1, .L26+40
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L26+44
	ldr	r1, .L26+48
	mov	lr, pc
	bx	r4
	mov	ip, #516
	mov	r3, #256
	strh	ip, [r5, #12]	@ movhi
	mov	r0, #3
	ldr	r2, .L26+52
	ldr	r1, .L26+56
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L26+60
	ldr	r1, .L26+64
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L26+68
	mov	lr, pc
	bx	r3
	ldr	r3, .L26+72
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L26+76
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L27:
	.align	2
.L26:
	.word	DMANow
	.word	startBGPal
	.word	100696064
	.word	startBGTiles
	.word	startBGMap
	.word	100712448
	.word	startBG1Tiles
	.word	100665344
	.word	startBG1Map
	.word	100679680
	.word	startBG2Tiles
	.word	100667392
	.word	startBG2Map
	.word	83886592
	.word	spritesheetPal
	.word	100728832
	.word	spritesheetTiles
	.word	hideSprites
	.word	waitForVBlank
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
	ldr	r3, .L30
	strh	r2, [r5]	@ movhi
	ldr	r4, .L30+4
	mov	lr, pc
	bx	r3
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L30+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L30+12
	ldr	r2, .L30+16
	ldr	r1, .L30+20
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L30+24
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L30+28
	ldr	r1, .L30+32
	mov	lr, pc
	bx	r4
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L30+36
	ldr	r1, .L30+40
	mov	lr, pc
	bx	r4
	mov	r2, #8
	mov	r1, #107
	mov	r3, #0
	ldr	r0, .L30+44
	strh	r1, [r0, #8]	@ movhi
	strh	r2, [r5, #8]	@ movhi
	ldr	r1, .L30+48
	ldr	r2, .L30+52
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	ldr	r3, .L30+56
	strh	r1, [r0, #10]	@ movhi
	strh	r2, [r0, #12]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L30+44
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L31:
	.align	2
.L30:
	.word	hideSprites
	.word	DMANow
	.word	instructionsBGPal
	.word	5840
	.word	100696064
	.word	instructionsBGTiles
	.word	instructionsBGMap
	.word	83886592
	.word	spritesheetPal
	.word	100728832
	.word	spritesheetTiles
	.word	shadowOAM
	.word	16598
	.word	20496
	.word	waitForVBlank
	.size	initInstructions, .-initInstructions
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
	ldr	r3, .L34
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L34+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L34+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L34+12
	ldr	r2, .L34+16
	ldr	r1, .L34+20
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L34+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L34+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L34+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L35:
	.align	2
.L34:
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
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, #0
	mov	r7, #1
	ldr	r4, .L44
	strh	r1, [r2]	@ movhi
	ldr	r3, .L44+4
	mov	lr, pc
	bx	r3
	ldr	r6, .L44+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L44+12
	str	r5, [r4, #20]
	str	r5, [r4, #24]
	str	r5, [r4, #28]
	str	r5, [r4, #32]
	str	r5, [r4, #36]
	str	r5, [r4, #40]
	str	r7, [r4, #44]
	mov	lr, pc
	bx	r6
	mov	r3, #1552
	mov	r0, #3
	ldr	r2, .L44+16
	ldr	r1, .L44+20
	mov	lr, pc
	bx	r6
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L44+24
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L37
	mov	r2, #3
	ldr	r1, .L44+28
	str	r3, [r4, #28]
	ldr	r3, .L44+32
	str	r1, [r4, #52]
	str	r3, [r4, #56]
	str	r2, [r4, #24]
.L38:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L44+36
	ldr	r1, .L44+40
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L44+44
	ldr	r1, .L44+48
	mov	lr, pc
	bx	r6
	mov	r3, #67108864
	mov	r2, #0
	mov	r0, #8
	ldr	r1, .L44+52
	strh	r0, [r3, #8]	@ movhi
	strh	r2, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	mov	lr, pc
	bx	r1
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L44+56
	mov	lr, pc
	bx	r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L37:
	cmp	r3, #2
	beq	.L42
	cmp	r3, #4
	mov	r3, #3
	beq	.L43
	ldr	r2, .L44+60
	str	r2, [r4, #52]
	ldr	r2, .L44+64
	str	r5, [r4, #28]
	str	r2, [r4, #56]
	str	r3, [r4, #24]
	b	.L38
.L42:
	mov	r3, #3
	ldr	r2, .L44+68
	str	r2, [r4, #52]
	ldr	r2, .L44+72
	ldr	r1, .L44+76
	str	r2, [r4, #60]
	ldr	r2, .L44+80
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L38
.L43:
	ldr	r2, .L44+84
	str	r2, [r4, #52]
	ldr	r2, .L44+88
	ldr	r1, .L44+92
	str	r2, [r4, #60]
	ldr	r2, .L44+96
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L38
.L45:
	.align	2
.L44:
	.word	.LANCHOR0
	.word	hideSprites
	.word	DMANow
	.word	menuPal
	.word	100696064
	.word	menuTiles
	.word	menuMap
	.word	openingDialogue
	.word	openingDialogueSizes
	.word	83886592
	.word	menuSpritesheetPal
	.word	100728832
	.word	menuSpritesheetTiles
	.word	waitForVBlank
	.word	shadowOAM
	.word	endingDialogue
	.word	endingDialogueSizes
	.word	menu1Dialogue
	.word	menu1Options
	.word	menu1DialogueSizes
	.word	menu1OptionSizes
	.word	menu2Dialogue
	.word	menu2Options
	.word	menu2DialogueSizes
	.word	menu2OptionSizes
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
	push	{r4, r5, r6, r7, lr}
	mov	ip, #4352
	mov	r5, #67108864
	sub	sp, sp, #12
	ldr	r4, .L48
	strh	ip, [r5]	@ movhi
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L48+4
	mov	lr, pc
	bx	r4
	ldr	r6, .L48+8
	mov	r0, #3
	ldr	r3, .L48+12
	ldr	r2, .L48+16
	ldr	r1, .L48+20
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L48+24
	mov	lr, pc
	bx	r4
	mov	r2, r6
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L48+28
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L48+32
	ldr	r1, .L48+36
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L48+40
	mov	lr, pc
	bx	r3
	mov	r3, #0
	mov	lr, #8
	mov	ip, #5
	ldr	r2, .L48+44
	ldr	r2, [r2, #68]
	strh	lr, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	ldrh	lr, [r6]
	mov	r1, #88
	strh	lr, [r6, #4]	@ movhi
	mov	r0, #92
	str	ip, [sp]
	ldr	r7, .L48+48
	mov	lr, pc
	bx	r7
	ldr	r3, .L48+52
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L48+56
	mov	lr, pc
	bx	r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L49:
	.align	2
.L48:
	.word	DMANow
	.word	winBGPal
	.word	83886592
	.word	5904
	.word	100696064
	.word	winBGTiles
	.word	winBGMap
	.word	spritesheetPal
	.word	100728832
	.word	spritesheetTiles
	.word	hideSprites
	.word	.LANCHOR0
	.word	drawNumberSprites
	.word	waitForVBlank
	.word	shadowOAM
	.size	initWin, .-initWin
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
	ldr	r4, .L64
	ldr	r3, .L64+4
	sub	sp, sp, #8
	mov	lr, pc
	bx	r3
	ldrb	r5, [r4, #48]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L60
	cmp	r5, #3
	beq	.L61
	ldr	r5, .L64+8
	mov	r0, #3
	ldr	r1, .L64+12
	mov	lr, pc
	bx	r5
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L64+16
	ldr	r1, .L64+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L64+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L64+28
	ldr	r1, .L64+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L64+36
	ldr	r1, .L64+40
	mov	lr, pc
	bx	r5
.L52:
	mov	r3, #67108864
	mov	ip, #4608
	ldr	r2, .L64+44
	ldr	r0, .L64+48
	strh	ip, [r3]	@ movhi
	strh	r2, [r3, #10]	@ movhi
	ldrh	r2, [r0]
	strh	r2, [r3, #20]	@ movhi
	mov	r2, #0
	ldr	ip, .L64+52
	ldrh	lr, [ip]
	ldr	r1, .L64+28
	strh	lr, [r3, #22]	@ movhi
	ldrh	lr, [r1, #34]
	str	lr, [r4, #72]
	ldrh	lr, [r1, #44]
	ldrh	r1, [r1, #46]
	str	lr, [r4, #76]
	str	r1, [r4, #80]
	strh	r2, [r3, #8]	@ movhi
	strh	r2, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	ldr	r3, [r4]
	cmp	r3, r2
	str	r2, [r4, #84]
	beq	.L62
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L62:
	mov	r2, #52
	mov	r1, #36
	str	r2, [ip]
	mov	r2, #60
	str	r3, [r4, #92]
	str	r3, [r4, #96]
	str	r3, [r4, #100]
	ldr	r3, .L64+56
	str	r1, [r0]
	str	r2, [r4, #88]
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L63
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L64+60
	mov	lr, pc
	bx	r3
.L56:
	ldr	r3, .L64+64
	mov	lr, pc
	bx	r3
	ldr	r3, .L64+68
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r2, [r4, #104]
	mov	r1, #16
	str	ip, [sp]
	mov	r3, #6
	mov	r0, #196
	ldr	r5, .L64+72
	mov	lr, pc
	bx	r5
	mov	r0, #0
	ldr	r3, .L64+76
	mov	lr, pc
	bx	r3
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L61:
	ldr	ip, .L64+8
	mov	r0, r5
	ldr	r1, .L64+80
	mov	r6, ip
	mov	lr, pc
	bx	ip
	mov	r0, r5
	mov	r3, #400
	ldr	r2, .L64+16
	ldr	r1, .L64+84
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L64+88
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #256
	ldr	r2, .L64+28
	ldr	r1, .L64+92
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, r5
	ldr	r2, .L64+36
	ldr	r1, .L64+96
	mov	lr, pc
	bx	r6
	b	.L52
.L60:
	ldr	r5, .L64+8
	mov	r0, #3
	ldr	r1, .L64+100
	mov	lr, pc
	bx	r5
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L64+16
	ldr	r1, .L64+104
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L64+108
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L64+28
	ldr	r1, .L64+112
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L64+36
	ldr	r1, .L64+116
	mov	lr, pc
	bx	r5
	b	.L52
.L63:
	mov	r0, #2
	ldr	r3, .L64+60
	mov	lr, pc
	bx	r3
	b	.L56
.L65:
	.align	2
.L64:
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
	.word	drawGuessFeedback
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
	ldr	r5, .L152
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #12
	beq	.L67
	ldr	r3, .L152+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L152+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L67:
	ldr	r4, .L152+12
	ldr	r0, [r4, #108]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L152+16
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L143
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L152+20
	mov	lr, pc
	bx	r3
.L69:
	ldr	r3, .L152+24
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L71
	ldr	r3, .L152+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L71
	ldr	r3, [r4, #112]
	cmp	r3, #0
	ble	.L144
.L140:
	ldr	r3, [r4, #124]
	cmp	r3, #0
	bne	.L83
.L80:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L152+28
.L141:
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	ldr	r1, .L152+32
	mov	lr, pc
	bx	r1
	ldrh	r3, [r5]
	tst	r3, #512
	bne	.L136
.L142:
	ldr	r5, .L152+36
	ldr	r6, .L152+40
.L86:
	ldr	r3, .L152+44
	mov	lr, pc
	bx	r3
	ldrb	r7, [r4, #48]	@ zero_extendqisi2
	cmp	r7, #1
	beq	.L145
	cmp	r7, #3
	beq	.L146
	mov	r0, #4
	ldr	r3, .L152+48
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L152+52
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L152+56
	mov	lr, pc
	bx	r3
.L89:
	ldr	r3, .L152+60
	mov	lr, pc
	bx	r3
	mov	r2, #5
	str	r2, [sp]
	mov	r3, #6
	mov	r0, #196
	mov	r1, #16
	ldr	r7, .L152+64
	ldr	r2, [r4, #104]
	mov	lr, pc
	bx	r7
	ldr	ip, [r4, #128]
	cmp	ip, #59
	ldr	r3, [r4, #92]
	ldr	r0, [r4, #104]
	beq	.L147
	cmp	r3, #0
	ble	.L92
	ldr	r1, [r4, #88]
.L93:
	ldr	r2, [r4, #132]
	rsb	lr, r3, #100
	cmp	lr, r2
	bgt	.L95
	ldr	r2, [r4, #136]
	cmp	r2, #0
	add	r2, r0, #5
	str	r2, [r4, #104]
	moveq	r0, r2
	mov	r2, #0
	addne	r0, r0, #6
	strne	r0, [r4, #104]
	str	r2, [r4, #132]
.L95:
	cmp	r3, #100
	ble	.L97
	mov	r3, #100
	str	r3, [r4, #92]
.L94:
	ldr	r2, .L152+68
	cmp	r0, r2
	subge	r2, r2, #1
	strge	r2, [r4, #104]
	ldr	r2, [r4, #96]
	cmp	r2, r3
	addlt	r3, r2, #1
	blt	.L102
	subgt	r3, r2, #1
.L102:
	cmp	r1, #0
	str	r3, [r4, #96]
	blt	.L148
	ldr	r2, [r4, #108]
	ldr	r1, [r4, #132]
	adds	r2, r2, #1
	add	r3, ip, #1
	and	r2, r2, #1
	ldr	ip, .L152+72
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #108]
	smull	r2, ip, r1, ip
	ldr	r0, .L152+76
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
	str	r3, [r4, #128]
	ldr	r3, [r4, #112]
	cmp	r3, #0
	subgt	r3, r3, #1
	strgt	r3, [r4, #112]
	ldr	r3, .L152+80
	str	r1, [r4, #132]
	ldr	r7, .L152+84
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r0, #3
	ldr	r1, .L152+88
	mov	r2, #117440512
	mov	lr, pc
	bx	r7
	ldr	r3, [r4, #84]
	cmp	r3, #0
	ldrh	r0, [r5]
	ldrh	r1, [r6]
	beq	.L108
	mov	ip, #67108864
	ldr	r3, .L152+92
	ldr	r4, .L152+96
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
.L108:
	mov	r3, #67108864
	strh	r0, [r3, #20]	@ movhi
	strh	r1, [r3, #22]	@ movhi
.L66:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L144:
	ldr	r6, .L152+100
	ldr	r0, [r6, #16]
	ldr	r3, [r6]
	ldr	r1, [r6, #4]
	add	r0, r0, r0, lsr #31
	add	r0, r3, r0, asr #1
	ldr	r2, .L152+104
	mov	r3, #512
	ldr	r7, .L152+108
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L76
	ldr	r3, [r6]
	ldr	r0, [r6, #16]
	ldr	r1, [r6, #4]
	add	r0, r0, r3
	ldr	r2, .L152+104
	mov	r3, #512
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L76
	ldr	r1, [r6, #4]
	mov	r3, #512
	ldr	r2, .L152+104
	ldr	r0, [r6]
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L76
.L71:
	ldr	r3, [r4, #112]
	cmp	r3, #0
	bgt	.L140
	ldr	r3, [r4, #100]
	cmp	r3, #0
	bne	.L149
.L85:
	ldrh	r3, [r5]
	tst	r3, #512
	beq	.L142
.L136:
	ldr	r3, .L152+4
	ldrh	r3, [r3]
	ands	r3, r3, #512
	bne	.L142
	ldr	r2, [r4, #84]
	cmp	r2, #0
	moveq	r2, #1
	movne	r2, #0
	str	r2, [r4, #84]
	beq	.L150
	mov	r2, #67108864
	mov	r1, #4608
	ldr	r5, .L152+36
	strh	r1, [r2]	@ movhi
	ldr	r6, .L152+40
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
	b	.L86
.L76:
	ldr	r1, [r6, #4]
	ldr	lr, .L152+112
	add	r1, r1, #8
	ldr	r2, [r6]
	asr	r3, r1, #31
	smull	r6, r1, lr, r1
	rsb	r3, r3, r1, asr #3
	smull	r1, lr, r2, lr
	asr	r2, r2, #31
	rsb	r2, r2, lr, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r2
	ldr	r2, .L152+92
	ldr	r2, [r2]
	sub	r3, r3, #5
	cmp	r2, r3
	ldr	r0, [r4, #92]
	ldr	ip, [r4, #116]
	beq	.L151
	mov	r3, #1
	mov	r2, #60
	cmp	ip, #0
	subeq	r0, r0, #25
	subne	r0, r0, #35
	str	r0, [r4, #92]
	str	r3, [r4, #124]
	str	r3, [r4, #100]
	str	r2, [r4, #112]
.L83:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L152+28
	b	.L141
.L92:
	cmp	r3, #0
	movne	r3, #0
	ldreq	r1, [r4, #88]
	ldrne	r1, [r4, #88]
	strne	r3, [r4, #92]
	b	.L94
.L147:
	ldr	r1, [r4, #88]
	cmp	r3, #0
	sub	r1, r1, #1
	str	r1, [r4, #88]
	ble	.L92
	sub	r3, r3, #1
	cmp	r3, #0
	str	r3, [r4, #92]
	bne	.L93
	b	.L94
.L146:
	mov	r0, r7
	ldr	r3, .L152+48
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L152+52
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L152+56
	mov	lr, pc
	bx	r3
	b	.L89
.L145:
	mov	r0, #2
	ldr	r3, .L152+48
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L152+52
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L152+56
	mov	lr, pc
	bx	r3
	b	.L89
.L143:
	mov	r0, #2
	ldr	r3, .L152+20
	mov	lr, pc
	bx	r3
	b	.L69
.L150:
	ldr	r5, .L152+84
	mov	r3, #144
	mov	r0, #3
	ldr	r2, .L152+116
	ldr	r1, .L152+120
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r0, #3
	ldr	r2, .L152+124
	ldr	r1, .L152+128
	mov	lr, pc
	bx	r5
	mov	r1, #67108864
	mov	lr, #4864
	ldr	r3, .L152+92
	ldr	r2, .L152+132
	ldr	r3, [r3]
	ldr	r7, .L152+96
	ldr	r5, .L152+36
	ldr	r6, .L152+40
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
	b	.L86
.L148:
	mov	lr, #0
	str	lr, [r5]
	mov	r5, #67108864
	ldr	ip, .L152+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	str	lr, [r6]
	stm	ip, {r0, r1, r2, r3}
	ldr	r6, .L152+136
	strh	lr, [r5, #20]	@ movhi
	strh	lr, [r5, #22]	@ movhi
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #48]
	beq	.L66
	cmp	r3, #3
	moveq	r3, #4
	movne	r3, #6
	ldrne	r2, [r4, #104]
	strb	r3, [r4, #48]
	strne	r2, [r4, #68]
	b	.L66
.L149:
	mov	r0, #0
	ldr	r2, [r4, #72]
	ldr	r3, .L152+28
	strh	r2, [r3, #34]	@ movhi
	ldr	r2, [r4, #76]
	strh	r2, [r3, #44]	@ movhi
	ldr	r2, [r4, #80]
	strh	r2, [r3, #46]	@ movhi
	ldr	r3, .L152+32
	str	r0, [r4, #100]
	mov	lr, pc
	bx	r3
	b	.L85
.L97:
	ldr	r3, [r4, #92]
	b	.L94
.L151:
	ldr	r3, [r4, #120]
	cmp	ip, #0
	addne	r0, r0, #60
	addeq	r0, r0, #50
	cmp	r3, #0
	str	r0, [r4, #92]
	ldr	r3, .L152+140
	addne	r0, r0, #10
	strne	r0, [r4, #92]
	mov	lr, pc
	bx	r3
	mov	r1, #0
	mov	r2, #1
	mov	r3, #60
	str	r1, [r4, #124]
	str	r2, [r4, #100]
	str	r3, [r4, #112]
	b	.L80
.L153:
	.align	2
.L152:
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
	.global	doMenu
	.syntax unified
	.arm
	.type	doMenu, %function
doMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, .L222
	ldr	r3, [r4, #36]
	cmp	r3, #1
	ldr	r2, [r4, #20]
	ldr	r1, [r4, #24]
	sub	sp, sp, #20
	ble	.L160
	mov	ip, #0
	ldr	r3, [r4, #56]
	str	ip, [r4, #36]
	ldr	r0, [r4, #40]
	ldr	r3, [r3, r2, lsl #2]
	cmp	r3, r0
	ble	.L156
	ldr	ip, [r4, #44]
	cmp	ip, #0
	bne	.L218
.L160:
	ldr	r3, .L222+4
	ldrh	r3, [r3]
	tst	r3, #16
	beq	.L161
	ldr	r0, .L222+8
	ldrh	ip, [r0]
	tst	ip, #16
	bne	.L161
	cmp	r2, r1
	blt	.L219
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq	.L161
	ldr	r0, [r4, #32]
	cmp	r0, #0
	moveq	r0, #1
	streq	r0, [r4, #32]
.L161:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L166
	ldr	r0, .L222+8
.L163:
	ldrh	r0, [r0]
	ands	ip, r0, #32
	bne	.L166
	cmp	r2, r1
	blt	.L167
	ldr	lr, [r4, #28]
	cmp	lr, #0
	beq	.L168
	ldr	lr, [r4, #32]
	cmp	lr, #1
	beq	.L220
	cmp	r3, #0
	beq	.L171
.L170:
	tst	r0, #8
	beq	.L185
.L181:
	ldr	ip, [r4, #28]
.L180:
	cmp	ip, #0
	bne	.L171
.L182:
	ldr	r3, [r4, #36]
	ldr	r2, .L222+12
	add	r3, r3, #1
	str	r3, [r4, #36]
	mov	lr, pc
	bx	r2
	ldr	r4, .L222+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L222+20
	mov	lr, pc
	bx	r4
.L154:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L166:
	cmp	r3, #0
	beq	.L172
	ldr	r0, .L222+8
.L164:
	ldrh	r3, [r0]
	tst	r3, #8
	bne	.L172
.L185:
	cmp	r2, r1
	blt	.L183
.L173:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L186
	cmp	r3, #2
	beq	.L221
	cmp	r3, #4
	bne	.L179
	mov	r1, #0
	mov	r2, #1
	mov	r3, #5
	str	r1, [r4, #32]
	str	r2, [r4, #140]
	b	.L175
.L168:
	cmp	r3, #0
	beq	.L182
	tst	r0, #8
	beq	.L173
.L172:
	cmp	r2, r1
	blt	.L182
	b	.L181
.L218:
	cmp	r2, r1
	bgt	.L160
	ldr	r1, [r4, #52]
	ldr	r2, [r1, r2, lsl #2]
	mov	r1, #2
	ldr	ip, .L222+24
	str	r0, [sp, #8]
	stm	sp, {r3, ip}
	mov	r0, r1
	mov	r3, #17
	ldr	ip, .L222+28
	mov	lr, pc
	bx	ip
	ldr	r3, [r4, #40]
	add	r3, r3, #1
	ldr	r2, [r4, #20]
	str	r3, [r4, #40]
	ldr	r0, [r4, #56]
	ldr	r0, [r0, r2, lsl #2]
	cmp	r3, r0
	ldr	r1, [r4, #24]
	blt	.L160
.L156:
	mov	r3, #0
	ldr	r1, [r4, #24]
	add	r2, r2, #1
	cmp	r2, r1
	str	r2, [r4, #20]
	str	r3, [r4, #40]
	str	r3, [r4, #44]
	blt	.L160
	ldr	r3, [r4, #28]
	cmp	r3, #0
	beq	.L160
	mvn	r6, #0
	ldr	r3, [r4, #60]
	ldr	r5, .L222+24
	ldr	r2, [r3]
	ldr	ip, [r4, #64]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	ldr	ip, [ip]
	mov	r3, #12
	mov	r1, #16
	mov	r0, #5
	str	ip, [sp]
	ldr	r7, .L222+28
	mov	lr, pc
	bx	r7
	ldr	r2, [r4, #60]
	ldr	r2, [r2, #4]
	stmib	sp, {r5, r6}
	ldr	ip, [r4, #64]
	ldr	ip, [ip, #4]
	mov	r1, #16
	mov	r3, #12
	mov	r0, #19
	str	ip, [sp]
	mov	lr, pc
	bx	r7
	ldr	r2, [r4, #20]
	ldr	r1, [r4, #24]
	b	.L160
.L167:
	cmp	r3, #0
	beq	.L182
	tst	r0, #8
	bne	.L182
.L183:
	ldr	r3, [r4, #44]
	cmp	r3, #0
	bne	.L154
	ldr	r3, .L222+32
	mov	lr, pc
	bx	r3
	mov	r3, #1
	str	r3, [r4, #44]
	b	.L154
.L219:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L163
	cmp	r3, #0
	bne	.L164
	b	.L182
.L220:
	cmp	r3, #0
	str	ip, [r4, #32]
	bne	.L170
.L171:
	ldr	r0, [r4, #32]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L222+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L182
.L186:
	mov	r3, #1
.L175:
	mov	r2, #0
	ldr	lr, .L222+40
	strb	r3, [r4, #48]
	add	r3, lr, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	ip, [r4, #28]
	stm	lr, {r0, r1, r2, r3}
	b	.L180
.L221:
	ldr	r3, [r4, #32]
	cmp	r3, #0
	mov	r3, #1
	streq	r3, [r4, #136]
	strne	r3, [r4, #116]
	mov	r3, #3
	b	.L175
.L179:
	mov	r2, #0
	ldr	ip, .L222+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L154
.L223:
	.align	2
.L222:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	menuMap
	.word	drawDialogue
	.word	clearDialogue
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
	ldr	r3, .L240
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L234
	ldr	r3, .L240+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L234
	str	lr, [sp, #-4]!
	ldr	lr, .L240+8
	ldr	r1, .L240+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L224
	ldr	r3, .L240+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L240+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L224:
	ldr	lr, [sp], #4
	bx	lr
.L234:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L240+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L240+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L241:
	.align	2
.L240:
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
	ldr	r3, .L247
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L247+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L247+8
	ldr	r2, .L247+12
	add	r3, ip, #48
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L248:
	.align	2
.L247:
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
	ldr	r3, .L258
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L258+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L258+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L258+12
	strb	ip, [r3, #48]
	str	ip, [r3, #104]
	ldr	lr, [sp], #4
	bx	lr
.L259:
	.align	2
.L258:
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
	ldr	r3, .L270
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L269
.L266:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L269:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L266
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L270
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L271:
	.align	2
.L270:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	shield
	.global	multBoost
	.global	jeapordy
	.global	scoreBoost
	.global	currentOptionSizes
	.global	currentButtonOptions
	.global	currentDialogueSizes
	.global	currentDialogueList
	.global	showingDialogue
	.global	charIndex
	.global	buttonPos
	.global	buttonActive
	.global	dialogueMax
	.global	dialogueCount
	.global	textDelay
	.global	bg2hOff
	.global	bg1hOff
	.global	bg2ShiftDelay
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
	.type	bg2ShiftDelay, %object
	.size	bg2ShiftDelay, 4
bg2ShiftDelay:
	.space	4
	.type	bg2hOff, %object
	.size	bg2hOff, 4
bg2hOff:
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
	.type	textDelay, %object
	.size	textDelay, 4
textDelay:
	.space	4
	.type	charIndex, %object
	.size	charIndex, 4
charIndex:
	.space	4
	.type	showingDialogue, %object
	.size	showingDialogue, 4
showingDialogue:
	.space	4
	.type	current_progress, %object
	.size	current_progress, 1
current_progress:
	.space	1
	.space	3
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
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.type	originalColors, %object
	.size	originalColors, 12
originalColors:
	.space	12
	.type	cheatActive, %object
	.size	cheatActive, 4
cheatActive:
	.space	4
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
	.type	jeapordy, %object
	.size	jeapordy, 4
jeapordy:
	.space	4
	.type	multBoost, %object
	.size	multBoost, 4
multBoost:
	.space	4
	.type	immunityColor, %object
	.size	immunityColor, 4
immunityColor:
	.space	4
	.type	timerDelay, %object
	.size	timerDelay, 4
timerDelay:
	.space	4
	.type	scoreDelay, %object
	.size	scoreDelay, 4
scoreDelay:
	.space	4
	.type	scoreBoost, %object
	.size	scoreBoost, 4
scoreBoost:
	.space	4
	.type	shield, %object
	.size	shield, 4
shield:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
