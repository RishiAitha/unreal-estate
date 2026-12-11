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
	mov	r4, #67108864
	ldr	r3, .L4
	strh	r2, [r4]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r5, .L4+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L4+8
	mov	lr, pc
	bx	r5
	mov	r0, #3
	ldr	r3, .L4+12
	ldr	r2, .L4+16
	ldr	r1, .L4+20
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L4+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L4+28
	ldr	r1, .L4+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L4+36
	ldr	r1, .L4+40
	mov	lr, pc
	bx	r5
	mov	r2, #0
	mov	lr, #30
	mov	ip, #1
	mov	r0, #8
	mvn	r1, #0
	ldr	r3, .L4+44
	str	lr, [r3, #12]
	str	ip, [r3, #16]
	strh	r0, [r4, #8]	@ movhi
	strh	r2, [r4, #16]	@ movhi
	strh	r2, [r4, #18]	@ movhi
	str	r2, [r3]
	str	r2, [r3, #4]
	str	r2, [r3, #8]
	ldrh	r3, [r4, #8]
	ldr	r0, .L4+48
	ldr	r2, .L4+52
	orr	r3, r3, #64
	strh	r3, [r4, #8]	@ movhi
	strh	r1, [r4, #76]	@ movhi
	ldr	r1, .L4+56
	strh	r2, [r0, #10]	@ movhi
	ldr	r2, .L4+60
	ldr	r3, .L4+64
	strh	r1, [r0, #8]	@ movhi
	strh	r2, [r0, #12]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L4+48
	mov	lr, pc
	bx	r5
	pop	{r4, r5, r6, lr}
	bx	lr
.L5:
	.align	2
.L4:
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
	.word	.LANCHOR0
	.word	shadowOAM
	.word	16598
	.word	4203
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
	ldr	r3, .L8
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L8+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L8+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L8+12
	ldr	r2, .L8+16
	ldr	r1, .L8+20
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L8+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L8+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L8+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L9:
	.align	2
.L8:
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
	ldr	r4, .L18
	strh	r1, [r2]	@ movhi
	ldr	r3, .L18+4
	mov	lr, pc
	bx	r3
	ldr	r6, .L18+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L18+12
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
	ldr	r2, .L18+16
	ldr	r1, .L18+20
	mov	lr, pc
	bx	r6
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L18+24
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L11
	mov	r2, #7
	ldr	r1, .L18+28
	str	r3, [r4, #28]
	ldr	r3, .L18+32
	str	r1, [r4, #52]
	str	r3, [r4, #56]
	str	r2, [r4, #24]
.L12:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L18+36
	ldr	r1, .L18+40
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L18+44
	ldr	r1, .L18+48
	mov	lr, pc
	bx	r6
	mov	r3, #67108864
	mov	ip, #30
	mov	r1, #8
	mov	r2, #0
	mvn	r0, #0
	str	ip, [r4, #12]
	strh	r1, [r3, #8]	@ movhi
	mov	r1, #1
	strh	r2, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	str	r2, [r4]
	str	r2, [r4, #4]
	str	r2, [r4, #8]
	ldrh	r2, [r3, #8]
	orr	r2, r2, #64
	strh	r2, [r3, #8]	@ movhi
	strh	r0, [r3, #76]	@ movhi
	ldr	r3, .L18+52
	str	r1, [r4, #16]
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L18+56
	mov	lr, pc
	bx	r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L11:
	cmp	r3, #2
	beq	.L16
	cmp	r3, #4
	beq	.L17
	mov	r3, #6
	ldr	r2, .L18+60
	str	r2, [r4, #52]
	ldr	r2, .L18+64
	str	r5, [r4, #28]
	str	r2, [r4, #56]
	str	r3, [r4, #24]
	b	.L12
.L16:
	mov	r3, #6
	ldr	r2, .L18+68
	str	r2, [r4, #52]
	ldr	r2, .L18+72
	ldr	r1, .L18+76
	str	r2, [r4, #60]
	ldr	r2, .L18+80
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L12
.L17:
	mov	r3, #5
	ldr	r2, .L18+84
	str	r2, [r4, #52]
	ldr	r2, .L18+88
	ldr	r1, .L18+92
	str	r2, [r4, #60]
	ldr	r2, .L18+96
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L12
.L19:
	.align	2
.L18:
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
	.global	doPause
	.syntax unified
	.arm
	.type	doPause, %function
doPause:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L25
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L25+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L25+8
	ldr	r2, .L25+12
	add	r3, ip, #48
	str	r1, [r2, #68]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L26:
	.align	2
.L25:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doPause, .-doPause
	.align	2
	.global	doStart
	.syntax unified
	.arm
	.type	doStart, %function
doStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	ip, .L57
	ldr	r1, [ip, #16]
	cmp	r1, #0
	push	{r4, lr}
	bne	.L53
	ldr	r3, [ip, #4]
	cmp	r3, #0
	bne	.L54
	ldr	r2, .L57+4
	ldrh	r3, [r2]
	tst	r3, #8
	beq	.L36
	ldr	r1, .L57+8
	ldrh	r1, [r1]
	tst	r1, #8
	beq	.L55
.L36:
	tst	r3, #4
	beq	.L37
	ldr	r3, .L57+8
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L37
	ldr	r3, [ip, #4]
	cmp	r3, #0
	bne	.L37
	mov	r3, #67108864
	mov	r0, #1
	mov	r1, #2
	ldrh	r2, [r3, #8]
	orr	r2, r2, #64
	str	r0, [ip, #4]
	strh	r2, [r3, #8]	@ movhi
	ldrh	r2, [r3, #10]
	orr	r2, r2, #64
	str	r1, [ip, #8]
	strh	r2, [r3, #10]	@ movhi
	ldrh	r2, [r3, #12]
	orr	r2, r2, #64
	strh	r2, [r3, #12]	@ movhi
.L37:
	add	r2, ip, #72
	ldm	r2, {r2, r3}
	cmp	r2, #2400
	moveq	r0, #1
	addeq	r3, r3, r0
	addne	r0, r2, #1
	streq	r3, [ip, #76]
	cmp	r3, #254
	movgt	r3, #0
	ldr	r1, [ip, #80]
	lslle	r2, r3, #16
	strgt	r3, [ip, #76]
	movgt	r2, r3
	lsrle	r2, r2, #16
	cmp	r1, #1200
	moveq	r1, #1
	ldr	r3, [ip, #84]
	addeq	r3, r3, r1
	streq	r3, [ip, #84]
	addne	r1, r1, #1
	cmp	r3, #254
	str	r0, [ip, #72]
	movgt	r0, #0
	strgt	r0, [ip, #84]
	movgt	r3, r0
	mov	r0, #67108864
	lslle	r3, r3, #16
	lsrle	r3, r3, #16
	str	r1, [ip, #80]
	pop	{r4, lr}
	strh	r2, [r0, #20]	@ movhi
	strh	r3, [r0, #24]	@ movhi
	bx	lr
.L54:
	ldr	r0, [ip]
	add	r0, r0, #1
	add	r2, r0, r0, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	mov	r2, #67108864
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r0, #30
	str	r0, [ip]
	strh	r3, [r2, #76]	@ movhi
	beq	.L56
.L30:
	ldr	r3, .L57+12
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L53:
	mov	r0, #67108864
	ldr	r1, [ip, #12]
	sub	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #0
	str	r1, [ip, #12]
	strh	r3, [r0, #76]	@ movhi
	movle	r3, #0
	strle	r3, [ip, #16]
	b	.L30
.L55:
	mov	r3, #67108864
	mov	r0, #1
	ldrh	r1, [r3, #8]
	orr	r1, r1, #64
	str	r0, [ip, #4]
	strh	r1, [r3, #8]	@ movhi
	ldrh	r1, [r3, #10]
	orr	r1, r1, #64
	str	r0, [ip, #8]
	strh	r1, [r3, #10]	@ movhi
	ldrh	r1, [r3, #12]
	orr	r1, r1, #64
	strh	r1, [r3, #12]	@ movhi
	ldrh	r3, [r2]
	b	.L36
.L56:
	ldr	r3, [ip, #8]
	ldr	lr, .L57+16
	cmp	r3, #1
	streq	r1, [ip, #68]
	addeq	r3, lr, #80
	addne	r3, lr, #32
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	mov	r3, #0
	str	r3, [ip]
	str	r3, [ip, #4]
	b	.L30
.L58:
	.align	2
.L57:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	waitForVBlank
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
	ldr	ip, .L80
	ldr	r1, [ip, #16]
	cmp	r1, #0
	push	{r4, lr}
	bne	.L76
	ldr	r3, [ip, #4]
	cmp	r3, #0
	bne	.L77
	ldr	r2, .L80+4
	ldrh	r3, [r2]
	tst	r3, #8
	beq	.L68
	ldr	r1, .L80+8
	ldrh	r1, [r1]
	tst	r1, #8
	beq	.L78
.L68:
	tst	r3, #4
	beq	.L59
	ldr	r3, .L80+8
	ldrh	r3, [r3]
	tst	r3, #4
	bne	.L59
	ldr	r3, [ip, #4]
	cmp	r3, #0
	bne	.L59
	mov	r2, #67108864
	mov	r0, #1
	mov	r1, #2
	ldrh	r3, [r2, #8]
	orr	r3, r3, #64
	str	r0, [ip, #4]
	str	r1, [ip, #8]
	strh	r3, [r2, #8]	@ movhi
	b	.L59
.L77:
	ldr	r0, [ip]
	add	r0, r0, #1
	add	r2, r0, r0, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	mov	r2, #67108864
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r0, #30
	str	r0, [ip]
	strh	r3, [r2, #76]	@ movhi
	beq	.L79
.L62:
	ldr	r3, .L80+12
	mov	lr, pc
	bx	r3
.L59:
	pop	{r4, lr}
	bx	lr
.L76:
	mov	r0, #67108864
	ldr	r1, [ip, #12]
	sub	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #0
	str	r1, [ip, #12]
	strh	r3, [r0, #76]	@ movhi
	movle	r3, #0
	strle	r3, [ip, #16]
	b	.L62
.L78:
	mov	r0, #67108864
	mov	r1, #1
	ldrh	r3, [r0, #8]
	orr	r3, r3, #64
	str	r1, [ip, #4]
	strh	r3, [r0, #8]	@ movhi
	str	r1, [ip, #8]
	ldrh	r3, [r2]
	b	.L68
.L79:
	ldr	r3, [ip, #8]
	ldr	lr, .L80+16
	cmp	r3, #1
	streq	r1, [ip, #68]
	addeq	r3, lr, #80
	addne	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	mov	r3, #0
	str	r3, [ip]
	str	r3, [ip, #4]
	b	.L62
.L81:
	.align	2
.L80:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	waitForVBlank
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
	ldr	ip, .L97
	ldr	r1, [ip, #16]
	cmp	r1, #0
	push	{r4, lr}
	bne	.L94
	ldr	r3, [ip, #4]
	cmp	r3, #0
	bne	.L95
	ldr	r3, .L97+4
	ldrh	r3, [r3]
	tst	r3, #8
	beq	.L82
	ldr	r3, .L97+8
	ldrh	r3, [r3]
	tst	r3, #8
	bne	.L82
	mov	r2, #67108864
	mov	r1, #1
	ldrh	r3, [r2, #8]
	orr	r3, r3, #64
	str	r1, [ip, #4]
	str	r1, [ip, #8]
	pop	{r4, lr}
	strh	r3, [r2, #8]	@ movhi
	bx	lr
.L95:
	ldr	r0, [ip]
	add	r0, r0, #1
	add	r2, r0, r0, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	mov	r2, #67108864
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r0, #30
	str	r0, [ip]
	strh	r3, [r2, #76]	@ movhi
	beq	.L96
.L85:
	ldr	r3, .L97+12
	mov	lr, pc
	bx	r3
.L82:
	pop	{r4, lr}
	bx	lr
.L94:
	mov	r0, #67108864
	ldr	r1, [ip, #12]
	sub	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #0
	str	r1, [ip, #12]
	strh	r3, [r0, #76]	@ movhi
	movle	r3, #0
	strle	r3, [ip, #16]
	b	.L85
.L96:
	ldr	r3, [ip, #8]
	cmp	r3, #1
	bne	.L89
	ldr	lr, .L97+16
	add	r3, lr, #16
	strb	r1, [ip, #48]
	str	r1, [ip, #88]
	str	r1, [ip, #92]
	str	r1, [ip, #96]
	str	r1, [ip, #100]
	str	r1, [ip, #104]
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
.L89:
	mov	r3, #0
	str	r3, [ip]
	str	r3, [ip, #4]
	b	.L85
.L98:
	.align	2
.L97:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	waitForVBlank
	.word	.LANCHOR1
	.size	doWin, .-doWin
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
	ldr	r4, .L171
	ldr	r3, [r4, #16]
	cmp	r3, #0
	sub	sp, sp, #20
	bne	.L163
	ldr	r3, [r4, #4]
	cmp	r3, #0
	bne	.L164
	ldr	r2, [r4, #36]
	cmp	r2, #1
	ble	.L109
	str	r3, [r4, #36]
	ldr	r2, [r4, #56]
	ldr	r3, [r4, #20]
	ldr	r0, [r4, #40]
	ldr	ip, [r2, r3, lsl #2]
	cmp	ip, r0
	ble	.L110
	ldr	r2, [r4, #44]
	cmp	r2, #0
	beq	.L109
	ldr	r2, [r4, #24]
	cmp	r3, r2
	ble	.L165
.L109:
	ldr	r3, .L171+4
	ldrh	r3, [r3]
	tst	r3, #16
	beq	.L112
	ldr	r2, .L171+8
	ldrh	r2, [r2]
	tst	r2, #16
	bne	.L112
	add	r1, r4, #20
	ldm	r1, {r1, r2}
	cmp	r1, r2
	blt	.L112
	ldr	r2, [r4, #28]
	cmp	r2, #0
	bne	.L166
.L112:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L113
	ldr	r2, .L171+8
	ldrh	r2, [r2]
	ands	r1, r2, #32
	bne	.L113
	ldr	ip, [r4, #20]
	ldr	r0, [r4, #24]
	cmp	ip, r0
	blt	.L114
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq	.L115
	ldr	r0, [r4, #32]
	cmp	r0, #1
	beq	.L167
	cmp	r3, #0
	bne	.L117
.L118:
	ldr	r0, [r4, #32]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L171+12
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
.L130:
	ldr	r3, [r4, #36]
	ldr	r2, .L171+16
	add	r3, r3, #1
	str	r3, [r4, #36]
	mov	lr, pc
	bx	r2
	ldr	r4, .L171+20
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L171+24
	mov	lr, pc
	bx	r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L164:
	mov	r0, #67108864
	ldr	r1, [r4]
	add	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #30
	str	r1, [r4]
	strh	r3, [r0, #76]	@ movhi
	beq	.L168
.L102:
	ldr	r3, .L171+16
	mov	lr, pc
	bx	r3
.L99:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L113:
	cmp	r3, #0
	beq	.L119
	ldr	r3, .L171+8
	ldrh	r3, [r3]
	tst	r3, #8
	bne	.L119
.L133:
	ldr	r3, [r4, #4]
	cmp	r3, #0
	bne	.L99
	add	r2, r4, #20
	ldm	r2, {r2, r3}
	cmp	r2, r3
	blt	.L169
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L134
	cmp	r3, #2
	beq	.L170
	cmp	r3, #4
	bne	.L125
	ldr	r3, [r4, #32]
	cmp	r3, #0
	mov	r3, #1
	streq	r3, [r4, #100]
	strne	r3, [r4, #104]
	mov	r3, #5
.L121:
	mov	r1, #67108864
	mov	r0, #1
	strb	r3, [r4, #48]
	ldrh	r2, [r1, #8]
	orr	r2, r2, #64
	ldr	r3, [r4, #28]
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	strh	r2, [r1, #8]	@ movhi
	b	.L128
.L119:
	add	r2, r4, #20
	ldm	r2, {r2, r3}
	cmp	r2, r3
	blt	.L130
.L129:
	ldr	r3, [r4, #28]
.L128:
	cmp	r3, #0
	beq	.L130
	b	.L118
.L163:
	mov	r0, #67108864
	ldr	r1, [r4, #12]
	sub	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #0
	str	r1, [r4, #12]
	strh	r3, [r0, #76]	@ movhi
	movle	r3, #0
	strle	r3, [r4, #16]
	b	.L102
.L165:
	mov	r1, #2
	ldr	r2, [r4, #52]
	ldr	r2, [r2, r3, lsl #2]
	ldr	r3, .L171+28
	str	ip, [sp]
	str	r3, [sp, #4]
	str	r0, [sp, #8]
	mov	r3, #17
	mov	r0, r1
	ldr	ip, .L171+32
	mov	lr, pc
	bx	ip
	ldr	r2, [r4, #40]
	add	r2, r2, #1
	ldr	r3, [r4, #20]
	str	r2, [r4, #40]
	ldr	r1, [r4, #56]
	ldr	r1, [r1, r3, lsl #2]
	cmp	r2, r1
	blt	.L109
.L110:
	mov	r2, #0
	ldr	r1, [r4, #24]
	add	r3, r3, #1
	cmp	r3, r1
	str	r3, [r4, #20]
	str	r2, [r4, #40]
	str	r2, [r4, #44]
	blt	.L109
	ldr	r3, [r4, #28]
	cmp	r3, r2
	beq	.L109
	mvn	r6, #0
	ldr	r3, [r4, #60]
	ldr	r5, .L171+28
	ldr	r2, [r3]
	ldr	ip, [r4, #64]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	ldr	ip, [ip]
	mov	r3, #12
	str	ip, [sp]
	mov	r1, #16
	mov	r0, #5
	ldr	r7, .L171+32
	mov	lr, pc
	bx	r7
	ldr	r2, [r4, #60]
	ldr	r2, [r2, #4]
	stmib	sp, {r5, r6}
	ldr	ip, [r4, #64]
	ldr	ip, [ip, #4]
	mov	r3, #12
	mov	r1, #16
	mov	r0, #19
	str	ip, [sp]
	mov	lr, pc
	bx	r7
	b	.L109
.L168:
	ldr	r3, [r4, #8]
	ldr	ip, .L171+36
	cmp	r3, #1
	addeq	r3, ip, #48
	addne	r3, ip, #96
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r3, #0
	str	r3, [r4, #68]
	str	r3, [r4]
	str	r3, [r4, #4]
	b	.L102
.L114:
	cmp	r3, #0
	beq	.L130
	tst	r2, #8
	beq	.L133
	b	.L130
.L169:
	ldr	r3, [r4, #44]
	cmp	r3, #0
	bne	.L99
	ldr	r3, .L171+40
	mov	lr, pc
	bx	r3
	mov	r3, #1
	str	r3, [r4, #44]
	b	.L99
.L166:
	ldr	r2, [r4, #32]
	cmp	r2, #0
	moveq	r2, #1
	streq	r2, [r4, #32]
	b	.L112
.L115:
	cmp	r3, #0
	beq	.L130
.L117:
	tst	r2, #8
	beq	.L133
	b	.L129
.L134:
	mov	r3, #1
	b	.L121
.L167:
	cmp	r3, #0
	str	r1, [r4, #32]
	bne	.L117
	b	.L118
.L170:
	ldr	r3, [r4, #32]
	cmp	r3, #0
	mov	r3, #1
	streq	r3, [r4, #92]
	strne	r3, [r4, #96]
	mov	r3, #3
	b	.L121
.L125:
	mov	r2, #67108864
	mov	r0, #1
	mov	r1, #2
	ldrh	r3, [r2, #8]
	orr	r3, r3, #64
	str	r0, [r4, #4]
	str	r1, [r4, #8]
	strh	r3, [r2, #8]	@ movhi
	b	.L99
.L172:
	.align	2
.L171:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	drawButton
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	menuMap
	.word	drawDialogue
	.word	.LANCHOR1
	.word	clearDialogue
	.size	doMenu, .-doMenu
	.align	2
	.global	initStart
	.syntax unified
	.arm
	.type	initStart, %function
initStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #0
	mov	r2, #234881024
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #8
	str	r3, [sp]
	str	r3, [sp, #4]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #255
	beq	.L174
	mov	r1, #1
	ldr	r3, .L186
	ldr	r0, .L186+4
	strb	r1, [sp]
	add	r2, sp, #3
.L175:
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	cmp	r3, r0
	strb	r1, [r2, #1]!
	bne	.L175
	ldrb	r2, [sp]	@ zero_extendqisi2
	ldr	r6, .L186+8
	ldr	r3, [sp, #4]
	cmp	r2, #0
	strb	r2, [r6, #108]
	str	r3, [r6, #112]
	beq	.L176
	str	r3, [r6, #116]
.L177:
	mov	r8, #1
	mov	r4, #67108864
	mov	ip, #5888
	mov	r7, #0
	mov	r0, #128
	ldr	r3, .L186+12
	ldrh	r2, [r3]
	orr	r2, r2, r8
	strh	r2, [r3]	@ movhi
	strh	r8, [r3, #8]	@ movhi
	ldrh	r3, [r4, #4]
	orr	r3, r3, #8
	strh	r3, [r4, #4]	@ movhi
	ldr	r1, .L186+16
	ldr	r2, .L186+20
	ldr	r3, .L186+24
	strh	ip, [r4]	@ movhi
	ldr	r5, .L186+28
	strh	r7, [r4, #128]	@ movhi
	strh	r0, [r4, #132]	@ movhi
	strh	r1, [r4, #130]	@ movhi
	mov	r0, #3
	str	r3, [r2, #4092]
	ldr	r1, .L186+32
	mov	r3, #256
	mov	r2, #83886080
	mov	lr, pc
	bx	r5
	mov	r3, #5632
	mov	r0, #3
	ldr	r2, .L186+36
	ldr	r1, .L186+40
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L186+44
	mov	lr, pc
	bx	r5
	mov	r3, #8
	mov	r0, #3
	strh	r3, [r4, #8]	@ movhi
	ldr	r2, .L186+48
	mov	r3, #848
	ldr	r1, .L186+52
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L186+56
	ldr	r1, .L186+60
	mov	lr, pc
	bx	r5
	mov	r3, #268
	mov	r0, #3
	strh	r3, [r4, #10]	@ movhi
	ldr	r2, .L186+64
	mov	r3, #272
	ldr	r1, .L186+68
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L186+72
	ldr	r1, .L186+76
	mov	lr, pc
	bx	r5
	mov	r3, #516
	mov	r0, #3
	strh	r3, [r4, #12]	@ movhi
	ldr	r2, .L186+80
	mov	r3, #256
	ldr	r1, .L186+84
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L186+88
	ldr	r1, .L186+92
	mov	lr, pc
	bx	r5
	mov	r0, #30
	mvn	r1, #0
	ldrh	r3, [r4, #8]
	orr	r3, r3, #64
	str	r0, [r6, #12]
	str	r8, [r6, #16]
	str	r7, [r6]
	str	r7, [r6, #4]
	str	r7, [r6, #8]
	strh	r3, [r4, #8]	@ movhi
	ldrh	r3, [r4, #10]
	orr	r3, r3, #64
	strh	r3, [r4, #10]	@ movhi
	ldrh	r3, [r4, #12]
	orr	r3, r3, #64
	strh	r3, [r4, #12]	@ movhi
	ldr	r2, .L186+96
	strh	r1, [r4, #76]	@ movhi
	mov	lr, pc
	bx	r2
	ldr	r3, .L186+100
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L186+104
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L174:
	ldr	r6, .L186+8
	strb	r3, [r6, #108]
.L176:
	mov	r1, #0
	mov	ip, #234881024
	mov	lr, #1
	mov	r2, sp
	str	r1, [sp]
	str	r1, [r6, #112]
	ldr	r3, .L186
	ldr	r0, .L186+4
	strb	lr, [ip]
.L178:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strb	r1, [r3], #1
	cmp	r3, r0
	bne	.L178
	b	.L177
.L187:
	.align	2
.L186:
	.word	234881025
	.word	234881029
	.word	.LANCHOR0
	.word	67109376
	.word	-1274
	.word	50360320
	.word	interruptHandler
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
	.global	playSFX
	.syntax unified
	.arm
	.type	playSFX, %function
playSFX:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #0
	mov	r2, #67108864
	ldr	r1, .L192+8
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	strh	r3, [r1, #6]	@ movhi
	str	r3, [r2, #208]
	ldrh	r1, [r2, #130]
	orr	r1, r1, #32768
	ldr	ip, .L192+12
	strh	r1, [r2, #130]	@ movhi
	cmp	r0, r3
	ldrh	r8, [ip, #8]
	strh	r3, [ip, #8]	@ movhi
	bne	.L189
	ldr	r2, .L192+16
	ldr	r3, .L192+20
	ldr	r5, .L192+24
	ldr	r0, [r2]
	ldr	r4, [r3]
	ldr	r6, .L192+28
	mov	lr, pc
	bx	r5
	adr	r3, .L192
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	mov	lr, pc
	bx	r5
	ldr	r5, .L192+32
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r5
	ldr	r3, .L192+36
	mov	r5, r0
	mov	r6, r1
	mov	r0, #16777216
	mov	r1, r4
	mov	lr, pc
	bx	r3
	ldr	r7, .L192+40
	rsb	r4, r0, #65536
.L190:
	mov	r1, r6
	mov	r0, r5
	ldr	r3, .L192+44
	mov	lr, pc
	bx	r3
	mov	r9, #128
	mov	lr, r0
	ldr	r5, .L192+48
	ldr	ip, .L192+8
	lsl	r1, r4, #16
	lsr	r1, r1, #16
	str	r4, [r5, #124]
	mov	r3, #910163968
	strh	r1, [ip, #4]	@ movhi
	ldr	r2, .L192+52
	strh	r9, [ip, #6]	@ movhi
	mov	r1, r7
	ldr	r6, .L192+56
	mov	r0, #2
	str	lr, [r5, #120]
	str	r7, [r5, #128]
	mov	lr, pc
	bx	r6
	ldr	r3, [r5, #136]
	ldr	r2, .L192+12
	strh	r8, [r2, #8]	@ movhi
	str	r3, [r5, #132]
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L189:
	ldr	r2, .L192+60
	ldr	r3, .L192+64
	ldr	r5, .L192+24
	ldr	r0, [r2]
	ldr	r4, [r3]
	ldr	r6, .L192+28
	mov	lr, pc
	bx	r5
	adr	r3, .L192
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	mov	lr, pc
	bx	r5
	ldr	r5, .L192+32
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r5
	ldr	r3, .L192+36
	mov	r5, r0
	mov	r6, r1
	mov	r0, #16777216
	mov	r1, r4
	mov	lr, pc
	bx	r3
	ldr	r7, .L192+68
	rsb	r4, r0, #65536
	b	.L190
.L193:
	.align	3
.L192:
	.word	1443109011
	.word	1078844686
	.word	67109120
	.word	67109376
	.word	correctEffect_length
	.word	correctEffect_sampleRate
	.word	__aeabi_ui2d
	.word	__aeabi_dmul
	.word	__aeabi_ddiv
	.word	__aeabi_uidiv
	.word	correctEffect_data
	.word	__aeabi_d2iz
	.word	.LANCHOR0
	.word	67109028
	.word	DMANow
	.word	wrongEffect_length
	.word	wrongEffect_sampleRate
	.word	wrongEffect_data
	.size	playSFX, .-playSFX
	.align	2
	.global	playMusic
	.syntax unified
	.arm
	.type	playMusic, %function
playMusic:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #0
	ldr	r2, .L202+8
	ldr	r0, .L202+12
	ldr	r1, .L202+16
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrh	r5, [r2, #8]
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r0, #2]	@ movhi
	ldr	r3, [r1]
	cmp	r3, #2
	beq	.L195
	ldr	r2, .L202+20
	ldr	r3, .L202+24
	ldr	r4, .L202+28
	ldr	r0, [r2]
	ldr	r8, [r3]
	ldr	r6, .L202+32
	mov	lr, pc
	bx	r4
	adr	r3, .L202
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r8
	mov	r7, r1
	mov	lr, pc
	bx	r4
	ldr	r4, .L202+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r4
	ldr	r3, .L202+40
	mov	lr, pc
	bx	r3
	mov	r1, r8
	ldr	r3, .L202+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r4, .L202+48
	ldr	r1, .L202+52
	rsb	r3, r0, #65536
.L196:
	mov	lr, #128
	ldr	ip, .L202+12
	lsl	r2, r3, #16
	lsr	r2, r2, #16
	str	r6, [r4, #140]
	str	r3, [r4, #144]
	str	r1, [r4, #148]
	mov	r3, #910163968
	strh	r2, [ip]	@ movhi
	ldr	r6, .L202+56
	ldr	r2, .L202+60
	strh	lr, [ip, #2]	@ movhi
	mov	r0, #1
	mov	lr, pc
	bx	r6
	ldr	r2, [r4, #136]
	ldr	r3, .L202+8
	str	r2, [r4, #152]
	strh	r5, [r3, #8]	@ movhi
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L195:
	ldr	r4, .L202+48
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L200
	cmp	r3, #3
	beq	.L201
	ldr	r2, .L202+64
	ldr	r3, .L202+68
	ldr	r6, .L202+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L202+32
	mov	lr, pc
	bx	r6
	adr	r3, .L202
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L202+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L202+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L202+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L202+72
	rsb	r3, r0, #65536
	b	.L196
.L201:
	ldr	r2, .L202+76
	ldr	r3, .L202+80
	ldr	r6, .L202+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L202+32
	mov	lr, pc
	bx	r6
	adr	r3, .L202
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L202+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L202+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L202+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L202+84
	rsb	r3, r0, #65536
	b	.L196
.L200:
	ldr	r2, .L202+88
	ldr	r3, .L202+92
	ldr	r6, .L202+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L202+32
	mov	lr, pc
	bx	r6
	adr	r3, .L202
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L202+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L202+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L202+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L202+96
	rsb	r3, r0, #65536
	b	.L196
.L203:
	.align	3
.L202:
	.word	1443109011
	.word	1078844686
	.word	67109376
	.word	67109120
	.word	.LANCHOR1
	.word	menuSong_length
	.word	menuSong_sampleRate
	.word	__aeabi_ui2d
	.word	__aeabi_dmul
	.word	__aeabi_ddiv
	.word	__aeabi_d2iz
	.word	__aeabi_uidiv
	.word	.LANCHOR0
	.word	menuSong_data
	.word	DMANow
	.word	67109024
	.word	level3Song_length
	.word	level3Song_sampleRate
	.word	level3Song_data
	.word	level2Song_length
	.word	level2Song_sampleRate
	.word	level2Song_data
	.word	level1Song_length
	.word	level1Song_sampleRate
	.word	level1Song_data
	.size	playMusic, .-playMusic
	.align	2
	.global	interruptHandler
	.syntax unified
	.arm
	.type	interruptHandler, %function
interruptHandler:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #0
	ldr	r3, .L212
	ldrh	r1, [r3, #2]
	tst	r1, #1
	push	{r4, lr}
	strh	r2, [r3, #8]	@ movhi
	beq	.L206
	ldr	r3, .L212+4
	ldr	r2, [r3, #136]
	ldr	r1, [r3, #152]
	add	r2, r2, #1
	ldr	r0, [r3, #140]
	sub	r1, r2, r1
	cmp	r1, r0
	str	r2, [r3, #136]
	bge	.L210
	ldr	r2, [r3, #120]
	cmp	r2, #0
	ble	.L206
.L211:
	add	r0, r3, #136
	ldmda	r0, {r0, r1}
	sub	r1, r1, r0
	cmp	r2, r1
	bgt	.L206
	mov	r1, #0
	mov	r2, #67108864
	ldr	r0, .L212+8
	strh	r1, [r0, #6]	@ movhi
	str	r1, [r2, #208]
	str	r1, [r3, #120]
	ldrh	r3, [r2, #130]
	orr	r3, r3, #32768
	strh	r3, [r2, #130]	@ movhi
.L206:
	mov	r1, #1
	ldr	r3, .L212
	ldrh	r2, [r3, #2]
	strh	r1, [r3, #8]	@ movhi
	strh	r2, [r3, #2]	@ movhi
	pop	{r4, lr}
	bx	lr
.L210:
	bl	playMusic
	ldr	r3, .L212+4
	ldr	r2, [r3, #120]
	cmp	r2, #0
	bgt	.L211
	b	.L206
.L213:
	.align	2
.L212:
	.word	67109376
	.word	.LANCHOR0
	.word	67109120
	.size	interruptHandler, .-interruptHandler
	.align	2
	.global	initGame
	.syntax unified
	.arm
	.type	initGame, %function
initGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L234
	ldr	r3, .L234+4
	sub	sp, sp, #16
	mov	lr, pc
	bx	r3
	ldrb	r6, [r4, #48]	@ zero_extendqisi2
	cmp	r6, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L229
	cmp	r6, #3
	beq	.L230
	ldr	r5, .L234+8
	mov	r0, #3
	ldr	r1, .L234+12
	mov	lr, pc
	bx	r5
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L234+16
	ldr	r1, .L234+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L234+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L234+28
	ldr	r1, .L234+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L234+36
	ldr	r1, .L234+40
	mov	lr, pc
	bx	r5
.L216:
	mov	r8, #67108864
	mov	r1, #4608
	mov	r2, #0
	strh	r1, [r8]	@ movhi
	ldr	r0, .L234+28
	ldrh	ip, [r0, #34]
	str	ip, [r4, #156]
	ldrh	ip, [r0, #44]
	ldrh	r0, [r0, #46]
	ldr	r6, [r4, #68]
	str	r0, [r4, #164]
	ldr	r0, .L234+44
	cmp	r6, r2
	str	r2, [r4, #168]
	str	ip, [r4, #160]
	strh	r0, [r8, #10]	@ movhi
	strh	r2, [r8, #8]	@ movhi
	strh	r2, [r8, #16]	@ movhi
	strh	r2, [r8, #18]	@ movhi
	beq	.L226
	ldr	r7, .L234+48
	ldr	r6, .L234+52
	ldr	r8, .L234+56
.L218:
	ldr	r3, .L234+60
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L231
	cmp	r0, #3
	beq	.L232
	mov	r0, #4
	ldr	r3, .L234+64
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L234+68
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L234+72
	mov	lr, pc
	bx	r3
.L223:
	ldr	r3, .L234+76
	mov	lr, pc
	bx	r3
	mov	r3, #5
	str	r3, [sp]
	mov	r1, #16
	ldr	r2, [r4, #88]
	mov	r0, #196
	mov	r3, #6
	mov	lr, pc
	bx	r8
	ldr	r3, .L234+80
	mov	lr, pc
	bx	r3
	mov	ip, #67108864
	ldrh	r4, [r7]
	ldrh	lr, [r6]
	mov	r3, #512
	strh	r4, [ip, #20]	@ movhi
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L234+84
	strh	lr, [ip, #22]	@ movhi
	mov	lr, pc
	bx	r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L226:
	bl	playMusic
	mov	r2, #36
	ldr	r7, .L234+48
	str	r2, [r7]
	mov	r2, #30
	str	r2, [r4, #12]
	mov	r2, #60
	str	r2, [r4, #172]
	mov	r2, #1
	mov	r1, #52
	mvn	r0, #0
	str	r2, [r4, #16]
	ldrh	r2, [r8, #8]
	str	r6, [r4]
	str	r6, [r4, #176]
	str	r6, [r4, #180]
	str	r6, [r4, #184]
	str	r6, [r4, #188]
	str	r6, [r4, #192]
	str	r6, [r4, #4]
	str	r6, [r4, #8]
	ldr	r6, .L234+52
	orr	r2, r2, #64
	str	r1, [r6]
	strh	r2, [r8, #8]	@ movhi
	ldrh	r2, [r8, #10]
	orr	r2, r2, #64
	strh	r2, [r8, #10]	@ movhi
	ldr	r1, .L234+88
	strh	r0, [r8, #76]	@ movhi
	mov	lr, pc
	bx	r1
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L233
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L234+92
	mov	lr, pc
	bx	r3
.L220:
	ldr	r3, .L234+96
	mov	lr, pc
	bx	r3
	ldr	r3, .L234+100
	mov	lr, pc
	bx	r3
	mov	r2, #5
	str	r2, [sp]
	mov	r3, #6
	mov	r1, #16
	mov	r0, #196
	ldr	r8, .L234+56
	ldr	r2, [r4, #88]
	mov	lr, pc
	bx	r8
	mov	r0, #0
	ldr	r3, .L234+104
	mov	lr, pc
	bx	r3
	b	.L218
.L230:
	ldr	r5, .L234+8
	mov	r0, r6
	ldr	r1, .L234+108
	mov	lr, pc
	bx	r5
	mov	r0, r6
	mov	r3, #400
	ldr	r2, .L234+16
	ldr	r1, .L234+112
	mov	lr, pc
	bx	r5
	mov	r0, r6
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L234+116
	mov	lr, pc
	bx	r5
	mov	r0, r6
	mov	r3, #256
	ldr	r2, .L234+28
	ldr	r1, .L234+120
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, r6
	ldr	r2, .L234+36
	ldr	r1, .L234+124
	mov	lr, pc
	bx	r5
	b	.L216
.L232:
	ldr	r3, .L234+64
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r3
	ldr	r0, [sp, #12]
	ldr	r3, .L234+68
	mov	lr, pc
	bx	r3
	ldr	r0, [sp, #12]
	ldr	r3, .L234+72
	mov	lr, pc
	bx	r3
	b	.L223
.L229:
	ldr	r5, .L234+8
	mov	r0, #3
	ldr	r1, .L234+128
	mov	lr, pc
	bx	r5
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L234+16
	ldr	r1, .L234+132
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L234+136
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L234+28
	ldr	r1, .L234+140
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L234+36
	ldr	r1, .L234+144
	mov	lr, pc
	bx	r5
	b	.L216
.L231:
	mov	r0, #2
	ldr	r3, .L234+64
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L234+68
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L234+72
	mov	lr, pc
	bx	r3
	b	.L223
.L233:
	mov	r0, #2
	ldr	r3, .L234+92
	mov	lr, pc
	bx	r3
	b	.L220
.L235:
	.align	2
.L234:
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
	.word	drawNumberSprites
	.word	drawPlayer
	.word	drawEnemies
	.word	drawHouses
	.word	drawCorrectHouse
	.word	drawUI
	.word	waitForVBlank
	.word	shadowOAM
	.word	initializePlayer
	.word	initializeEnemies
	.word	initializeHouses
	.word	initializeUI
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
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, .L342
	ldr	ip, [r4, #16]
	cmp	ip, #0
	sub	sp, sp, #28
	bne	.L329
	ldr	r5, [r4, #4]
	cmp	r5, #0
	bne	.L330
	ldr	r3, .L342+4
	ldrh	r3, [r3]
	tst	r3, #4
	beq	.L248
	ldr	r3, .L342+8
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L342+12
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L248:
	ldr	r0, [r4, #196]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L342+16
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L331
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L342+20
	mov	lr, pc
	bx	r3
.L250:
	ldr	r3, .L342+24
	mov	lr, pc
	bx	r3
	ldr	r3, .L342+4
	ldrh	r3, [r3]
	tst	r3, #1
	beq	.L252
	ldr	r3, .L342+8
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L252
	ldr	r3, [r4, #192]
	cmp	r3, #0
	ble	.L332
.L326:
	ldr	r3, [r4, #200]
	cmp	r3, #0
	bne	.L262
.L260:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L342+28
.L327:
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	ldr	r1, .L342+32
	mov	lr, pc
	bx	r1
	ldr	r3, .L342+4
	ldrh	r3, [r3]
	tst	r3, #512
	bne	.L322
.L328:
	ldr	r9, .L342+36
	ldr	r8, .L342+40
	ldr	r7, .L342+44
	b	.L265
.L330:
	mov	lr, #67108864
	ldr	r1, [r4]
	add	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #30
	str	r1, [r4]
	strh	r3, [lr, #76]	@ movhi
	beq	.L333
.L239:
	ldr	r3, .L342+48
	mov	lr, pc
	bx	r3
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	bx	lr
.L252:
	ldr	r3, [r4, #192]
	cmp	r3, #0
	bgt	.L326
	ldr	r3, [r4, #184]
	cmp	r3, #0
	bne	.L334
.L264:
	ldr	r3, .L342+4
	ldrh	r3, [r3]
	tst	r3, #512
	beq	.L328
.L322:
	ldr	r3, .L342+8
	ldrh	r3, [r3]
	ands	r3, r3, #512
	bne	.L328
	ldr	r2, [r4, #168]
	cmp	r2, #0
	moveq	r2, #1
	movne	r2, #0
	str	r2, [r4, #168]
	beq	.L335
	mov	r2, #67108864
	mov	r1, #4608
	ldr	r9, .L342+36
	strh	r1, [r2]	@ movhi
	ldr	r8, .L342+40
	strh	r3, [r2, #8]	@ movhi
	ldr	r7, .L342+44
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
.L265:
	ldr	r3, .L342+52
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L336
	cmp	r0, #3
	beq	.L337
	mov	r0, #4
	ldr	r3, .L342+56
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L342+60
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L342+64
	mov	lr, pc
	bx	r3
.L268:
	ldr	r3, .L342+68
	mov	lr, pc
	bx	r3
	mov	r3, #5
	str	r3, [sp]
	mov	r1, #16
	mov	r3, #6
	mov	r0, #196
	ldr	r2, [r4, #88]
	ldr	ip, .L342+72
	mov	lr, pc
	bx	ip
	ldr	r3, [r4, #188]
	cmp	r3, #59
	ldr	r1, [r4, #176]
	beq	.L338
.L270:
	cmp	r1, #0
	ble	.L271
	ldr	r2, [r4, #204]
	rsb	r0, r1, #100
	cmp	r0, r2
	ldr	lr, [r4, #88]
	ble	.L272
	mov	ip, lr
	ldr	lr, .L342+76
	add	r0, r2, #1
	smull	r2, lr, r0, lr
	asr	r2, r0, #31
	rsb	r2, r2, lr, asr #5
	add	r2, r2, r2, lsl #2
	add	r2, r2, r2, lsl #2
	sub	r2, r0, r2, lsl #2
.L273:
	cmp	r1, #100
	movle	r5, r1
	movgt	r5, #100
	strgt	r5, [r4, #176]
.L277:
	ldr	r1, .L342+80
	cmp	ip, r1
	subge	r1, r1, #1
	strge	r1, [r4, #88]
	ldr	r1, [r4, #180]
	cmp	r1, r5
	addlt	r5, r1, #1
	blt	.L281
	subgt	r5, r1, #1
.L281:
	ldr	r1, [r4, #172]
	cmp	r1, #0
	str	r5, [r4, #180]
	blt	.L339
.L282:
	ldr	r1, .L342+84
	add	r3, r3, #1
	str	r2, [r4, #204]
	smull	r2, r1, r3, r1
	ldr	r2, [r4, #196]
	adds	r2, r2, #1
	and	r2, r2, #1
	rsbmi	r2, r2, #0
	add	r1, r1, r3
	str	r2, [r4, #196]
	asr	r2, r3, #31
	rsb	r2, r2, r1, asr #5
	rsb	r2, r2, r2, lsl #4
	sub	r3, r3, r2, lsl #2
	str	r3, [r4, #188]
	ldr	r3, [r4, #192]
	cmp	r3, #0
	subgt	r3, r3, #1
	strgt	r3, [r4, #192]
	ldr	r3, .L342+48
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r0, #3
	ldr	r1, .L342+88
	mov	r2, #117440512
	mov	lr, pc
	bx	r7
	ldr	r3, [r4, #168]
	cmp	r3, #0
	ldrh	r0, [r9]
	ldrh	r1, [r8]
	beq	.L284
	mov	ip, #67108864
	ldr	r3, .L342+92
	ldr	r4, .L342+96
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
.L284:
	mov	r3, #67108864
	strh	r0, [r3, #20]	@ movhi
	strh	r1, [r3, #22]	@ movhi
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	bx	lr
.L329:
	mov	r0, #67108864
	ldr	r1, [r4, #12]
	sub	r1, r1, #1
	add	r2, r1, r1, lsr #31
	asr	r2, r2, #1
	lsl	r2, r2, #16
	asr	r2, r2, #16
	lsl	r3, r2, #8
	orr	r3, r3, r2, lsl #4
	orr	r3, r2, r3
	orr	r3, r3, r2, lsl #12
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	r1, #0
	str	r1, [r4, #12]
	strh	r3, [r0, #76]	@ movhi
	movle	r3, #0
	strle	r3, [r4, #16]
	b	.L239
.L332:
	ldr	r3, .L342+100
	ldr	r0, [r3, #16]
	ldr	r1, [r3, #4]
	ldr	r3, [r3]
	add	r0, r0, r0, lsr #31
	add	r0, r3, r0, asr #1
	ldr	r2, .L342+104
	mov	r3, #512
	ldr	ip, .L342+108
	add	r1, r1, #2
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L257
	ldr	r6, .L342+100
	ldr	r3, [r6]
	ldr	r0, [r6, #16]
	ldr	r1, [r6, #4]
	add	r0, r0, r3
	ldr	r2, .L342+104
	mov	r3, #512
	ldr	r7, .L342+108
	sub	r0, r0, #1
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L257
	ldr	r1, [r6, #4]
	mov	r3, #512
	ldr	r2, .L342+104
	ldr	r0, [r6]
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	bne	.L252
.L257:
	ldr	r3, .L342+100
	ldr	r1, [r3, #4]
	ldr	r0, .L342+112
	add	r1, r1, #8
	ldr	r2, [r3]
	asr	r3, r1, #31
	smull	ip, r1, r0, r1
	rsb	r3, r3, r1, asr #3
	smull	r1, r0, r2, r0
	asr	r2, r2, #31
	rsb	r2, r2, r0, asr #3
	add	r3, r3, r3, lsl #2
	add	r3, r3, r2
	ldr	r2, .L342+92
	ldr	r2, [r2]
	sub	r3, r3, #5
	cmp	r3, r2
	beq	.L340
	mov	r0, #1
	bl	playSFX
	ldr	r3, [r4, #176]
	sub	r2, r3, #25
	str	r2, [r4, #176]
	ldr	r2, [r4, #96]
	cmp	r2, #0
	subne	r3, r3, #35
	mov	r2, #60
	strne	r3, [r4, #176]
	mov	r3, #1
	str	r2, [r4, #192]
	str	r3, [r4, #200]
	str	r3, [r4, #184]
.L262:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L342+28
	b	.L327
.L333:
	ldr	r5, [r4, #8]
	cmp	r5, #1
	beq	.L341
.L243:
	mov	r3, #0
	str	r3, [r4]
	str	r3, [r4, #4]
	b	.L239
.L339:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	bne	.L282
	mov	r1, #67108864
	mov	r0, #1
	str	r0, [r4, #4]
	str	r0, [r4, #8]
	ldrh	r0, [r1, #8]
	orr	r0, r0, #64
	strh	r0, [r1, #8]	@ movhi
	ldrh	r0, [r1, #10]
	orr	r0, r0, #64
	strh	r0, [r1, #10]	@ movhi
	b	.L282
.L271:
	cmp	r1, #0
	ldr	r1, [r4, #204]
	ldr	r0, .L342+76
	add	r1, r1, #1
	smull	r2, r0, r1, r0
	asr	r2, r1, #31
	rsb	r2, r2, r0, asr #5
	add	r2, r2, r2, lsl #2
	add	r2, r2, r2, lsl #2
	sub	r2, r1, r2, lsl #2
	movne	r1, #0
	ldr	ip, [r4, #88]
	strne	r1, [r4, #176]
	b	.L277
.L338:
	ldr	r2, [r4, #172]
	cmp	r1, #0
	sub	r2, r2, #1
	str	r2, [r4, #172]
	ble	.L271
	sub	r1, r1, #2
	str	r1, [r4, #176]
	b	.L270
.L272:
	ldr	r2, [r4, #92]
	add	ip, lr, #5
	cmp	r2, #0
	str	ip, [r4, #88]
	addne	ip, lr, #6
	mov	r2, #1
	strne	ip, [r4, #88]
	b	.L273
.L337:
	ldr	r3, .L342+56
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r3
	ldr	r0, [sp, #12]
	ldr	r3, .L342+60
	mov	lr, pc
	bx	r3
	ldr	r0, [sp, #12]
	ldr	r3, .L342+64
	mov	lr, pc
	bx	r3
	b	.L268
.L331:
	mov	r0, #2
	ldr	r3, .L342+20
	mov	lr, pc
	bx	r3
	b	.L250
.L336:
	mov	r0, #2
	ldr	r3, .L342+56
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L342+60
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L342+64
	mov	lr, pc
	bx	r3
	b	.L268
.L334:
	mov	r0, #0
	ldr	r2, [r4, #156]
	ldr	r3, .L342+28
	strh	r2, [r3, #34]	@ movhi
	ldr	r2, [r4, #160]
	strh	r2, [r3, #44]	@ movhi
	ldr	r2, [r4, #164]
	strh	r2, [r3, #46]	@ movhi
	ldr	r3, .L342+32
	str	r0, [r4, #184]
	mov	lr, pc
	bx	r3
	b	.L264
.L335:
	ldr	ip, .L342+44
	mov	r3, #144
	mov	r0, #3
	ldr	r2, .L342+116
	ldr	r1, .L342+120
	mov	r6, ip
	mov	r7, ip
	mov	lr, pc
	bx	ip
	mov	r3, #4096
	mov	r0, #3
	ldr	r2, .L342+124
	ldr	r1, .L342+128
	mov	lr, pc
	bx	r6
	mov	r0, #67108864
	mov	r1, #4864
	ldr	r3, .L342+92
	ldr	lr, .L342+132
	ldr	r3, [r3]
	ldr	r2, .L342+96
	ldr	ip, .L342+36
	ldr	r6, .L342+40
	mov	r9, ip
	mov	r8, r6
	ldr	ip, [ip]
	ldr	r6, [r6]
	strh	r1, [r0]	@ movhi
	strh	lr, [r0, #8]	@ movhi
	smull	lr, r1, r2, r3
	asr	r2, r3, #31
	rsb	lr, r2, r1, asr #1
	add	lr, lr, lr, lsl #2
	sub	r2, r2, r1, asr #1
	sub	r3, r3, lr
	rsb	r3, r3, #4
	add	r2, r2, #4
	add	r3, r3, r3, lsl #1
	add	r2, r2, r2, lsl #1
	add	ip, ip, r3, lsl #4
	add	r1, r6, r2, lsl #4
	lsl	ip, ip, #16
	lsl	r1, r1, #16
	lsr	ip, ip, #16
	lsr	r1, r1, #16
	strh	ip, [r0, #16]	@ movhi
	strh	r1, [r0, #18]	@ movhi
	b	.L265
.L341:
	ldr	r3, .L342+36
	ldr	r6, .L342+12
	str	ip, [r3]
	ldr	r2, .L342+40
	add	r3, r6, #80
	str	ip, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	strh	ip, [lr, #20]	@ movhi
	ldr	r3, .L342+136
	strh	ip, [lr, #22]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #48]
	beq	.L245
	cmp	r3, #3
	moveq	r3, #4
	strbeq	r3, [r4, #48]
	beq	.L245
	mov	r2, #6
	ldr	r3, [r4, #88]
	ldr	r1, [r4, #116]
	cmp	r3, r1
	strb	r2, [r4, #48]
	ble	.L245
	mov	r1, #234881024
	str	r3, [sp, #20]
	str	r3, [r4, #116]
	str	r3, [r4, #112]
	ldr	r0, .L342+140
	ldr	r3, .L342+144
	strb	r5, [r1]
	add	r2, sp, #20
.L247:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strb	r1, [r3], #1
	cmp	r3, r0
	bne	.L247
.L245:
	bl	playMusic
	b	.L243
.L340:
	mov	r0, #0
	bl	playSFX
	ldr	r3, [r4, #176]
	add	r2, r3, #50
	str	r2, [r4, #176]
	ldr	r2, [r4, #96]
	cmp	r2, #0
	addne	r3, r3, #60
	strne	r3, [r4, #176]
	ldr	r3, [r4, #100]
	cmp	r3, #0
	ldrne	r3, [r4, #176]
	addne	r3, r3, #10
	strne	r3, [r4, #176]
	ldr	r3, .L342+148
	mov	lr, pc
	bx	r3
	mov	r2, #0
	mov	r3, #1
	mov	r1, #60
	str	r2, [r4, #200]
	str	r1, [r4, #192]
	str	r3, [r4, #184]
	b	.L260
.L343:
	.align	2
.L342:
	.word	.LANCHOR0
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	updatePlayer
	.word	updateEnemies
	.word	updateUI
	.word	83886592
	.word	drawGuessFeedback
	.word	hOff
	.word	vOff
	.word	DMANow
	.word	waitForVBlank
	.word	drawPlayer
	.word	drawEnemies
	.word	drawHouses
	.word	drawCorrectHouse
	.word	drawUI
	.word	drawNumberSprites
	.word	1374389535
	.word	100000
	.word	-2004318071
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
	.word	234881029
	.word	234881025
	.word	chooseCorrectHouse
	.size	doGame, .-doGame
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
	mov	r3, #4352
	mov	r4, #67108864
	sub	sp, sp, #12
	strh	r3, [r4]	@ movhi
	bl	playMusic
	ldr	r5, .L346
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L346+4
	mov	lr, pc
	bx	r5
	ldr	r6, .L346+8
	mov	r3, #6144
	mov	r0, #3
	ldr	r2, .L346+12
	ldr	r1, .L346+16
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L346+20
	mov	lr, pc
	bx	r5
	mov	r2, r6
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L346+24
	mov	lr, pc
	bx	r5
	mov	r0, #3
	ldr	r2, .L346+28
	ldr	r1, .L346+32
	mov	r3, #16384
	mov	lr, pc
	bx	r5
	ldr	r3, .L346+36
	mov	lr, pc
	bx	r3
	mov	r7, #30
	mov	r3, #0
	mov	lr, #1
	mov	r1, #8
	mvn	ip, #0
	mov	r0, #5
	ldr	r2, .L346+40
	str	lr, [r2, #16]
	str	r7, [r2, #12]
	strh	r1, [r4, #8]	@ movhi
	strh	r3, [r4, #16]	@ movhi
	strh	r3, [r4, #18]	@ movhi
	ldrh	r1, [r4, #8]
	orr	r1, r1, #64
	str	r3, [r2]
	str	r3, [r2, #4]
	str	r3, [r2, #8]
	ldr	r2, [r2, #116]
	strh	r1, [r4, #8]	@ movhi
	strh	ip, [r4, #76]	@ movhi
	ldrh	r1, [r6]
	ldr	r4, .L346+44
	strh	r1, [r6, #4]	@ movhi
	mov	r1, #88
	str	r0, [sp]
	mov	r0, #92
	mov	lr, pc
	bx	r4
	ldr	r3, .L346+48
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L346+52
	mov	lr, pc
	bx	r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L347:
	.align	2
.L346:
	.word	DMANow
	.word	winBGPal
	.word	83886592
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
	.global	setupInterrupts
	.syntax unified
	.arm
	.type	setupInterrupts, %function
setupInterrupts:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #1
	mov	r1, #67108864
	ldr	r2, .L349
	ldr	r3, .L349+4
	ldr	ip, .L349+8
	str	ip, [r3, #4092]
	ldrh	r3, [r2]
	orr	r3, r3, r0
	strh	r3, [r2]	@ movhi
	ldrh	r3, [r1, #4]
	orr	r3, r3, #8
	strh	r0, [r2, #8]	@ movhi
	strh	r3, [r1, #4]	@ movhi
	bx	lr
.L350:
	.align	2
.L349:
	.word	67109376
	.word	50360320
	.word	interruptHandler
	.size	setupInterrupts, .-setupInterrupts
	.align	2
	.global	driveStates
	.syntax unified
	.arm
	.type	driveStates, %function
driveStates:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L361
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L360
.L357:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L360:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L357
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L361
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L362:
	.align	2
.L361:
	.word	.LANCHOR1
	.size	driveStates, .-driveStates
	.global	save
	.global	currentSfxData
	.global	currentSfxLength
	.global	sfxTimerInterval
	.global	sfxStartTime
	.global	currentSongData
	.global	currentMusicLength
	.global	vBlankCount
	.global	songTimerInterval
	.global	musicStartTime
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
	.global	inEntry
	.global	entryDelay
	.global	transitionOption
	.global	inTransition
	.global	transitionDelay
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
	.type	transitionDelay, %object
	.size	transitionDelay, 4
transitionDelay:
	.space	4
	.type	inTransition, %object
	.size	inTransition, 4
inTransition:
	.space	4
	.type	transitionOption, %object
	.size	transitionOption, 4
transitionOption:
	.space	4
	.type	entryDelay, %object
	.size	entryDelay, 4
entryDelay:
	.space	4
	.type	inEntry, %object
	.size	inEntry, 4
inEntry:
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
	.type	score, %object
	.size	score, 4
score:
	.space	4
	.type	scoreBoost, %object
	.size	scoreBoost, 4
scoreBoost:
	.space	4
	.type	jeapordy, %object
	.size	jeapordy, 4
jeapordy:
	.space	4
	.type	multBoost, %object
	.size	multBoost, 4
multBoost:
	.space	4
	.type	shield, %object
	.size	shield, 4
shield:
	.space	4
	.type	save, %object
	.size	save, 8
save:
	.space	8
	.type	highScore, %object
	.size	highScore, 4
highScore:
	.space	4
	.type	currentSfxLength, %object
	.size	currentSfxLength, 4
currentSfxLength:
	.space	4
	.type	sfxTimerInterval, %object
	.size	sfxTimerInterval, 4
sfxTimerInterval:
	.space	4
	.type	currentSfxData, %object
	.size	currentSfxData, 4
currentSfxData:
	.space	4
	.type	sfxStartTime, %object
	.size	sfxStartTime, 4
sfxStartTime:
	.space	4
	.type	vBlankCount, %object
	.size	vBlankCount, 4
vBlankCount:
	.space	4
	.type	currentMusicLength, %object
	.size	currentMusicLength, 4
currentMusicLength:
	.space	4
	.type	songTimerInterval, %object
	.size	songTimerInterval, 4
songTimerInterval:
	.space	4
	.type	currentSongData, %object
	.size	currentSongData, 4
currentSongData:
	.space	4
	.type	musicStartTime, %object
	.size	musicStartTime, 4
musicStartTime:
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
	.type	timerDelay, %object
	.size	timerDelay, 4
timerDelay:
	.space	4
	.type	immunityDelay, %object
	.size	immunityDelay, 4
immunityDelay:
	.space	4
	.type	playerDelay, %object
	.size	playerDelay, 4
playerDelay:
	.space	4
	.type	immunityColor, %object
	.size	immunityColor, 4
immunityColor:
	.space	4
	.type	scoreDelay, %object
	.size	scoreDelay, 4
scoreDelay:
	.space	4
	.global	__aeabi_d2iz
	.global	__aeabi_uidiv
	.global	__aeabi_ddiv
	.global	__aeabi_dmul
	.global	__aeabi_ui2d
	.ident	"GCC: (devkitARM) 15.2.0"
