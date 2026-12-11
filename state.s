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
	mov	ip, #4352
	ldr	r0, .L37+44
	ldr	r1, .L37+48
	strh	ip, [r3]	@ movhi
	strh	r0, [r3, #8]	@ movhi
	ldrh	r0, [r1]
	ldr	r2, .L37+28
	strh	r0, [r3, #16]	@ movhi
	ldr	r0, .L37+52
	ldrh	ip, [r2, #34]
	str	ip, [r4, #16]
	ldrh	ip, [r0]
	strh	ip, [r3, #18]	@ movhi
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
	push	{r4, r5, r6, lr}
	ldr	r5, .L93
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #8
	beq	.L40
	ldr	r3, .L93+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L93+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L40:
	ldr	r4, .L93+12
	ldr	r0, [r4, #48]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L93+16
	mov	lr, pc
	bx	r3
	ldr	r3, .L93+20
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L41
	ldr	r3, .L93+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L41
	ldr	r3, [r4, #52]
	cmp	r3, #0
	ble	.L86
.L84:
	ldr	r3, [r4, #56]
	cmp	r3, #0
	bne	.L48
.L47:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L93+24
.L85:
	ldr	r1, .L93+28
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	mov	lr, pc
	bx	r1
	b	.L50
.L86:
	ldr	r5, .L93+32
	ldr	r3, [r5, #16]
	ldm	r5, {r0, r1}
	add	r3, r3, r3, lsr #31
	add	r0, r0, r3, asr #1
	ldr	r2, .L93+36
	mov	r3, #512
	ldr	ip, .L93+40
	add	r1, r1, #2
	mov	lr, pc
	bx	ip
	cmp	r0, #2
	beq	.L46
	ldr	r3, [r5]
	ldr	r0, [r5, #16]
	ldr	r1, [r5, #4]
	add	r0, r0, r3
	ldr	r2, .L93+36
	mov	r3, #512
	ldr	r6, .L93+40
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L46
	ldr	r1, [r5, #4]
	mov	r3, #512
	ldr	r2, .L93+36
	ldr	r0, [r5]
	add	r1, r1, #2
	mov	lr, pc
	bx	r6
	cmp	r0, #2
	beq	.L46
.L41:
	ldr	r3, [r4, #52]
	cmp	r3, #0
	bgt	.L84
	ldr	r3, [r4, #40]
	cmp	r3, #0
	bne	.L87
.L50:
	ldr	r3, .L93+44
	mov	lr, pc
	bx	r3
	ldr	r3, .L93+48
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r5, .L93+52
	ldr	r2, [r4, #44]
	mov	r3, #10
	mov	r1, #16
	mov	r0, #196
	str	ip, [sp]
	mov	lr, pc
	bx	r5
	ldrb	r5, [r4, #12]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L88
	cmp	r5, #3
	beq	.L89
	mov	r0, #4
	ldr	r3, .L93+56
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L93+60
	mov	lr, pc
	bx	r3
.L52:
	ldr	r3, [r4, #60]
	cmp	r3, #59
	ldr	r1, [r4, #28]
	ldr	r2, [r4, #32]
	beq	.L90
.L54:
	cmp	r2, #0
	ble	.L55
	ldr	ip, [r4, #64]
	rsb	r0, r2, #100
	cmp	r0, ip
	ldrle	r0, [r4, #44]
	addle	r0, r0, #1
	strle	r0, [r4, #44]
	movle	r0, #0
	strle	r0, [r4, #64]
	cmp	r2, #99
	movgt	r0, #100
	movgt	r2, r0
	strgt	r0, [r4, #32]
.L65:
	ldr	r0, [r4, #36]
	cmp	r0, r2
	addlt	r2, r0, #1
	blt	.L59
	subgt	r2, r0, #1
.L59:
	cmp	r1, #0
	str	r2, [r4, #36]
	blt	.L91
	ldr	r0, .L93+64
	add	r3, r3, #1
	smull	r2, r0, r3, r0
	ldr	r2, [r4, #48]
	ldr	r1, [r4, #64]
	adds	r2, r2, #1
	and	r2, r2, #1
	ldr	ip, .L93+68
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #48]
	smull	r2, ip, r1, ip
	asr	r2, r1, #31
	rsb	r2, r2, ip, asr #5
	add	r2, r2, r2, lsl #2
	add	r2, r2, r2, lsl #2
	add	r0, r0, r3
	sub	r1, r1, r2, lsl #2
	asr	r2, r3, #31
	ldr	ip, [r4, #52]
	rsb	r2, r2, r0, asr #5
	rsb	r2, r2, r2, lsl #4
	cmp	ip, #0
	sub	r3, r3, r2, lsl #2
	str	r3, [r4, #60]
	subgt	ip, ip, #1
	ldr	r3, .L93+72
	str	r1, [r4, #64]
	strgt	ip, [r4, #52]
	mov	lr, pc
	bx	r3
	ldr	r4, .L93+76
	mov	r3, #512
	mov	r2, #117440512
	ldr	r1, .L93+80
	mov	r0, #3
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	ldr	r1, .L93+84
	ldr	r2, .L93+88
	ldrh	r1, [r1]
	ldrh	r2, [r2]
	strh	r1, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
.L39:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L46:
	ldr	r3, [r5, #4]
	ldr	r1, .L93+92
	ldr	r2, [r5]
	add	r3, r3, #8
	smull	ip, r0, r1, r3
	smull	ip, r1, r2, r1
	asr	r3, r3, #31
	rsb	r3, r3, r0, asr #3
	asr	r2, r2, #31
	ldr	r0, .L93+96
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r1, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r1, r3
	ldr	r3, [r4, #32]
	beq	.L92
	mov	r2, #1
	mov	r1, #60
	sub	r3, r3, #25
	str	r3, [r4, #32]
	str	r2, [r4, #56]
	str	r2, [r4, #40]
	str	r1, [r4, #52]
.L48:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L93+24
	b	.L85
.L55:
	mov	r0, #0
	mov	r2, r0
	str	r0, [r4, #32]
	b	.L65
.L90:
	sub	r1, r1, #1
	cmp	r2, #0
	str	r1, [r4, #28]
	ble	.L55
	sub	r2, r2, #1
	str	r2, [r4, #32]
	b	.L54
.L89:
	mov	r0, r5
	ldr	r3, .L93+56
	mov	lr, pc
	bx	r3
	mov	r0, r5
	ldr	r3, .L93+60
	mov	lr, pc
	bx	r3
	b	.L52
.L88:
	mov	r0, #2
	ldr	r3, .L93+56
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L93+60
	mov	lr, pc
	bx	r3
	b	.L52
.L91:
	mov	lr, #0
	mov	r5, #67108864
	ldr	ip, .L93+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r2, .L93+84
	str	lr, [r2]
	ldr	r2, .L93+88
	ldr	r3, .L93+100
	str	lr, [r2]
	strh	lr, [r5, #16]	@ movhi
	strh	lr, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r3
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
	strne	r2, [r4, #68]
	b	.L39
.L87:
	mov	r0, #0
	add	r1, r4, #16
	ldm	r1, {r1, r2}
	ldr	r3, .L93+24
	strh	r1, [r3, #34]	@ movhi
	ldr	r1, [r4, #24]
	strh	r2, [r3, #44]	@ movhi
	strh	r1, [r3, #46]	@ movhi
	ldr	r2, .L93+28
	str	r0, [r4, #40]
	mov	lr, pc
	bx	r2
	b	.L50
.L92:
	add	r3, r3, #50
	ldr	r2, .L93+104
	str	r3, [r4, #32]
	mov	lr, pc
	bx	r2
	mov	r1, #0
	mov	r2, #1
	mov	r3, #60
	str	r1, [r4, #56]
	str	r2, [r4, #40]
	str	r3, [r4, #52]
	b	.L47
.L94:
	.align	2
.L93:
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
	ldr	r3, .L97
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L97+4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L97+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L97+12
	ldr	r2, .L97+16
	ldr	r1, .L97+20
	mov	lr, pc
	bx	r4
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L97+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L97+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L97+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L98:
	.align	2
.L97:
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
	ldr	r4, .L101
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L101+4
	mov	lr, pc
	bx	r4
	mov	r3, #464
	mov	r0, #3
	ldr	r2, .L101+8
	ldr	r1, .L101+12
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L101+16
	mov	r3, #1024
	mov	lr, pc
	bx	r4
	ldr	r3, .L101+20
	mov	lr, pc
	bx	r3
	mov	r6, #8
	mov	lr, #67108864
	mov	ip, #5
	ldr	r3, .L101+24
	mov	r1, #90
	ldr	r2, [r3, #68]
	mov	r0, #100
	strh	r6, [lr, #8]	@ movhi
	mov	r3, #10
	str	ip, [sp]
	ldr	r5, .L101+28
	mov	lr, pc
	bx	r5
	ldr	r3, .L101+32
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L101+36
	mov	lr, pc
	bx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L102:
	.align	2
.L101:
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
	ldr	r4, .L113
	ldr	r3, .L113+4
	sub	sp, sp, #8
	strh	r1, [r2]	@ movhi
	mov	lr, pc
	bx	r3
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, r6
	str	r6, [r4, #72]
	str	r6, [r4, #76]
	str	r6, [r4, #80]
	str	r6, [r4, #84]
	beq	.L110
	cmp	r3, #2
	beq	.L111
	cmp	r3, #4
	mov	r2, #83886080
	mov	r3, #256
	beq	.L112
	ldr	r5, .L113+8
	mov	r0, #3
	ldr	r1, .L113+12
	mov	lr, pc
	bx	r5
	mov	r3, #688
	mov	r0, #3
	ldr	r2, .L113+16
	ldr	r1, .L113+20
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L113+24
	mov	r0, #3
	mov	lr, pc
	bx	r5
	mov	r2, #3
	ldr	r3, .L113+28
	ldr	r1, .L113+32
	str	r2, [r4, #76]
	str	r1, [r4, #92]
	str	r6, [r4, #80]
	str	r3, [r4, #88]
.L105:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L113+36
	ldr	r1, .L113+40
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L113+44
	ldr	r1, .L113+48
	mov	lr, pc
	bx	r5
	mov	ip, #67108864
	mov	lr, #8
	mov	r1, #2
	ldr	r2, [r4, #88]
	ldr	r0, .L113+52
	strh	lr, [ip, #8]	@ movhi
	ldr	r2, [r2]
	str	r0, [sp, #4]
	ldr	r0, [r4, #92]
	ldr	r0, [r0]
	mov	r3, #17
	str	r0, [sp]
	ldr	r6, .L113+56
	mov	r0, r1
	mov	lr, pc
	bx	r6
	ldr	r3, [r4, #72]
	ldr	r2, .L113+60
	add	r3, r3, #1
	str	r3, [r4, #72]
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L113+64
	mov	lr, pc
	bx	r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L110:
	ldr	r5, .L113+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L113+68
	mov	lr, pc
	bx	r5
	mov	r3, #688
	mov	r0, #3
	ldr	r2, .L113+16
	ldr	r1, .L113+72
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L113+52
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L113+76
	ldr	r0, .L113+80
.L109:
	str	r2, [r4, #76]
	str	r3, [r4, #80]
	ldr	r2, .L113+84
	ldr	r3, .L113+88
	str	r0, [r4, #92]
	str	r1, [r4, #88]
	str	r2, [r4, #96]
	str	r3, [r4, #100]
	b	.L105
.L112:
	ldr	r5, .L113+8
	mov	r0, #3
	ldr	r1, .L113+92
	mov	lr, pc
	bx	r5
	mov	r3, #688
	mov	r0, #3
	ldr	r2, .L113+16
	ldr	r1, .L113+96
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L113+100
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L113+104
	ldr	r0, .L113+108
	str	r2, [r4, #76]
	str	r3, [r4, #80]
	ldr	r2, .L113+112
	ldr	r3, .L113+116
	str	r0, [r4, #92]
	str	r1, [r4, #88]
	str	r2, [r4, #96]
	str	r3, [r4, #100]
	b	.L105
.L111:
	ldr	r5, .L113+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L113+120
	mov	lr, pc
	bx	r5
	mov	r3, #688
	mov	r0, #3
	ldr	r2, .L113+16
	ldr	r1, .L113+124
	mov	lr, pc
	bx	r5
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L113+128
	mov	lr, pc
	bx	r5
	mov	r2, #3
	mov	r3, #1
	ldr	r1, .L113+132
	ldr	r0, .L113+136
	b	.L109
.L114:
	.align	2
.L113:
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
	ldr	r3, .L174
	ldrh	r3, [r3]
	ldr	r4, .L174+4
	tst	r3, #16
	ldr	r1, [r4, #72]
	ldr	r0, [r4, #76]
	sub	sp, sp, #8
	beq	.L116
	ldr	r2, .L174+8
	ldrh	ip, [r2]
	tst	ip, #16
	bne	.L116
	cmp	r1, r0
	blt	.L171
	ldr	r2, [r4, #80]
	cmp	r2, #0
	beq	.L116
	ldr	r2, [r4, #84]
	cmp	r2, #0
	moveq	r2, #1
	streq	r2, [r4, #84]
.L116:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L121
	ldr	r2, .L174+8
.L118:
	ldrh	r2, [r2]
	ands	ip, r2, #32
	bne	.L121
	cmp	r1, r0
	blt	.L122
	ldr	lr, [r4, #80]
	cmp	lr, #0
	beq	.L123
	ldr	lr, [r4, #84]
	cmp	lr, #1
	beq	.L172
	cmp	r3, #0
	beq	.L126
.L125:
	tst	r2, #8
	beq	.L136
.L132:
	ldr	lr, [r4, #80]
.L131:
	cmp	lr, #0
	bne	.L126
.L133:
	ldr	r3, .L174+12
	mov	lr, pc
	bx	r3
	ldr	r4, .L174+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L174+20
	mov	lr, pc
	bx	r4
.L115:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L121:
	cmp	r3, #0
	beq	.L127
	ldr	r2, .L174+8
.L119:
	ldrh	r3, [r2]
	tst	r3, #8
	bne	.L127
.L136:
	cmp	r1, r0
	blt	.L135
.L128:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L137
	cmp	r3, #2
	beq	.L138
	cmp	r3, #4
	bne	.L173
	mov	r3, #5
	b	.L130
.L123:
	cmp	r3, #0
	beq	.L133
	tst	r2, #8
	beq	.L128
.L127:
	cmp	r1, r0
	blt	.L133
	b	.L132
.L171:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L118
	cmp	r3, #0
	bne	.L119
	b	.L133
.L122:
	cmp	r3, #0
	beq	.L133
	tst	r2, #8
	bne	.L133
.L135:
	ldr	r3, .L174+24
	mov	lr, pc
	bx	r3
	mov	r1, #2
	ldr	r0, [r4, #72]
	ldr	r2, [r4, #88]
	ldr	ip, .L174+28
	ldr	r2, [r2, r0, lsl #2]
	str	ip, [sp, #4]
	ldr	ip, [r4, #92]
	ldr	r0, [ip, r0, lsl #2]
	mov	r3, #17
	str	r0, [sp]
	ldr	ip, .L174+32
	mov	r0, r1
	mov	lr, pc
	bx	ip
	ldr	r3, [r4, #72]
	ldr	r2, [r4, #76]
	add	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #72]
	blt	.L115
	ldr	r3, [r4, #80]
	cmp	r3, #0
	beq	.L115
	add	r2, r4, #96
	ldm	r2, {r2, r3}
	ldr	r5, .L174+28
	ldr	r2, [r2]
	str	r5, [sp, #4]
	ldr	r3, [r3]
	mov	r1, #16
	str	r3, [sp]
	mov	r0, #5
	mov	r3, #12
	ldr	r6, .L174+32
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
	b	.L115
.L172:
	cmp	r3, #0
	str	ip, [r4, #84]
	bne	.L125
.L126:
	ldr	r0, [r4, #84]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L174+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L133
.L137:
	mov	r3, #1
.L130:
	mov	r2, #0
	ldr	ip, .L174+40
	strb	r3, [r4, #12]
	add	r3, ip, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	lr, [r4, #80]
	stm	ip, {r0, r1, r2, r3}
	b	.L131
.L173:
	mov	r2, #0
	ldr	ip, .L174+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L115
.L138:
	mov	r3, #3
	b	.L130
.L175:
	.align	2
.L174:
	.word	oldButtons
	.word	.LANCHOR0
	.word	buttons
	.word	waitForVBlank
	.word	DMANow
	.word	shadowOAM
	.word	clearDialogue
	.word	openingMap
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
	ldr	r3, .L192
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L186
	ldr	r3, .L192+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L186
	str	lr, [sp, #-4]!
	ldr	lr, .L192+8
	ldr	r1, .L192+12
	add	r2, lr, #48
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L176
	ldr	r3, .L192+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L192+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L176:
	ldr	lr, [sp], #4
	bx	lr
.L186:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L192+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L192+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L193:
	.align	2
.L192:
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
	ldr	r3, .L199
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L199+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L199+8
	ldr	r2, .L199+12
	add	r3, ip, #48
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L200:
	.align	2
.L199:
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
	ldr	r3, .L210
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L210+4
	ldrh	r3, [r3]
	ands	ip, r3, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L210+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L210+12
	strb	ip, [r3, #12]
	str	ip, [r3, #44]
	ldr	lr, [sp], #4
	bx	lr
.L211:
	.align	2
.L210:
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
