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
	ldr	r4, .L26+4
	mov	lr, pc
	bx	r3
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L26+8
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r3, .L26+12
	ldr	r2, .L26+16
	ldr	r1, .L26+20
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L26+24
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L26+28
	ldr	r1, .L26+32
	mov	lr, pc
	bx	r4
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L26+36
	ldr	r1, .L26+40
	mov	lr, pc
	bx	r4
	mov	r2, #8
	mov	r1, #107
	mov	r3, #0
	ldr	r0, .L26+44
	strh	r1, [r0, #8]	@ movhi
	strh	r2, [r5, #8]	@ movhi
	ldr	r1, .L26+48
	ldr	r2, .L26+52
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	ldr	r3, .L26+56
	strh	r1, [r0, #10]	@ movhi
	strh	r2, [r0, #12]	@ movhi
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L26+44
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L27:
	.align	2
.L26:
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
	ldr	r3, .L30
	strh	r2, [r5]	@ movhi
	mov	lr, pc
	bx	r3
	ldr	r4, .L30+4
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
	mov	r0, #3
	mov	r3, #1024
	mov	r2, #100663296
	ldr	r1, .L30+24
	mov	lr, pc
	bx	r4
	mov	r3, #0
	mov	r1, #8
	ldr	r2, .L30+28
	strh	r1, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	mov	lr, pc
	bx	r2
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L30+32
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L31:
	.align	2
.L30:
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
	ldr	r4, .L40
	strh	r1, [r2]	@ movhi
	ldr	r3, .L40+4
	mov	lr, pc
	bx	r3
	ldr	r6, .L40+8
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L40+12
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
	ldr	r2, .L40+16
	ldr	r1, .L40+20
	mov	lr, pc
	bx	r6
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L40+24
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, r5
	bne	.L33
	mov	r2, #7
	ldr	r1, .L40+28
	str	r3, [r4, #28]
	ldr	r3, .L40+32
	str	r1, [r4, #52]
	str	r3, [r4, #56]
	str	r2, [r4, #24]
.L34:
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L40+36
	ldr	r1, .L40+40
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L40+44
	ldr	r1, .L40+48
	mov	lr, pc
	bx	r6
	mov	r3, #67108864
	mov	r2, #0
	mov	r0, #8
	ldr	r1, .L40+52
	strh	r0, [r3, #8]	@ movhi
	strh	r2, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	mov	lr, pc
	bx	r1
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L40+56
	mov	lr, pc
	bx	r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L33:
	cmp	r3, #2
	beq	.L38
	cmp	r3, #4
	beq	.L39
	mov	r3, #6
	ldr	r2, .L40+60
	str	r2, [r4, #52]
	ldr	r2, .L40+64
	str	r5, [r4, #28]
	str	r2, [r4, #56]
	str	r3, [r4, #24]
	b	.L34
.L38:
	mov	r3, #6
	ldr	r2, .L40+68
	str	r2, [r4, #52]
	ldr	r2, .L40+72
	ldr	r1, .L40+76
	str	r2, [r4, #60]
	ldr	r2, .L40+80
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L34
.L39:
	mov	r3, #5
	ldr	r2, .L40+84
	str	r2, [r4, #52]
	ldr	r2, .L40+88
	ldr	r1, .L40+92
	str	r2, [r4, #60]
	ldr	r2, .L40+96
	str	r7, [r4, #28]
	str	r1, [r4, #56]
	str	r2, [r4, #64]
	str	r3, [r4, #24]
	b	.L34
.L41:
	.align	2
.L40:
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
	.global	doMenu
	.syntax unified
	.arm
	.type	doMenu, %function
doMenu:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, .L112
	ldr	r3, [r4, #36]
	cmp	r3, #1
	ldr	r2, [r4, #20]
	ldr	r1, [r4, #24]
	sub	sp, sp, #20
	ble	.L48
	mov	ip, #0
	ldr	r3, [r4, #56]
	str	ip, [r4, #36]
	ldr	r0, [r4, #40]
	ldr	r3, [r3, r2, lsl #2]
	cmp	r3, r0
	ble	.L44
	ldr	ip, [r4, #44]
	cmp	ip, #0
	bne	.L108
.L48:
	ldr	r3, .L112+4
	ldrh	r3, [r3]
	tst	r3, #16
	beq	.L49
	ldr	r0, .L112+8
	ldrh	ip, [r0]
	tst	ip, #16
	bne	.L49
	cmp	r2, r1
	blt	.L109
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq	.L49
	ldr	r0, [r4, #32]
	cmp	r0, #0
	moveq	r0, #1
	streq	r0, [r4, #32]
.L49:
	tst	r3, #32
	and	r3, r3, #8
	beq	.L54
	ldr	r0, .L112+8
.L51:
	ldrh	r0, [r0]
	ands	ip, r0, #32
	bne	.L54
	cmp	r2, r1
	blt	.L55
	ldr	lr, [r4, #28]
	cmp	lr, #0
	beq	.L56
	ldr	lr, [r4, #32]
	cmp	lr, #1
	beq	.L110
	cmp	r3, #0
	beq	.L59
.L58:
	tst	r0, #8
	beq	.L75
.L71:
	ldr	ip, [r4, #28]
.L70:
	cmp	ip, #0
	bne	.L59
.L72:
	ldr	r3, [r4, #36]
	ldr	r2, .L112+12
	add	r3, r3, #1
	str	r3, [r4, #36]
	mov	lr, pc
	bx	r2
	ldr	r4, .L112+16
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L112+20
	mov	lr, pc
	bx	r4
.L42:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L54:
	cmp	r3, #0
	beq	.L60
	ldr	r0, .L112+8
.L52:
	ldrh	r3, [r0]
	tst	r3, #8
	bne	.L60
.L75:
	cmp	r2, r1
	blt	.L74
.L61:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L76
	cmp	r3, #2
	beq	.L111
	cmp	r3, #4
	bne	.L67
	ldr	r3, [r4, #32]
	cmp	r3, #0
	mov	r3, #1
	streq	r3, [r4, #76]
	strne	r3, [r4, #80]
	mov	r3, #5
	b	.L63
.L56:
	cmp	r3, #0
	beq	.L72
	tst	r0, #8
	beq	.L61
.L60:
	cmp	r2, r1
	blt	.L72
	b	.L71
.L108:
	cmp	r2, r1
	bgt	.L48
	ldr	r1, [r4, #52]
	ldr	r2, [r1, r2, lsl #2]
	mov	r1, #2
	ldr	ip, .L112+24
	str	r0, [sp, #8]
	stm	sp, {r3, ip}
	mov	r0, r1
	mov	r3, #17
	ldr	ip, .L112+28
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
	blt	.L48
.L44:
	mov	r3, #0
	ldr	r1, [r4, #24]
	add	r2, r2, #1
	cmp	r2, r1
	str	r2, [r4, #20]
	str	r3, [r4, #40]
	str	r3, [r4, #44]
	blt	.L48
	ldr	r3, [r4, #28]
	cmp	r3, #0
	beq	.L48
	mvn	r6, #0
	ldr	r3, [r4, #60]
	ldr	r5, .L112+24
	ldr	r2, [r3]
	ldr	ip, [r4, #64]
	str	r5, [sp, #4]
	str	r6, [sp, #8]
	ldr	ip, [ip]
	mov	r3, #12
	mov	r1, #16
	mov	r0, #5
	str	ip, [sp]
	ldr	r7, .L112+28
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
	b	.L48
.L55:
	cmp	r3, #0
	beq	.L72
	tst	r0, #8
	bne	.L72
.L74:
	ldr	r3, [r4, #44]
	cmp	r3, #0
	bne	.L42
	ldr	r3, .L112+32
	mov	lr, pc
	bx	r3
	mov	r3, #1
	str	r3, [r4, #44]
	b	.L42
.L109:
	tst	r3, #32
	and	r3, r3, #8
	bne	.L51
	cmp	r3, #0
	bne	.L52
	b	.L72
.L110:
	cmp	r3, #0
	str	ip, [r4, #32]
	bne	.L58
.L59:
	ldr	r0, [r4, #32]
	rsb	r0, r0, r0, lsl #3
	lsl	r0, r0, #4
	mov	r1, #116
	ldr	r3, .L112+36
	add	r0, r0, #32
	mov	lr, pc
	bx	r3
	b	.L72
.L76:
	mov	r3, #1
.L63:
	mov	r2, #0
	ldr	lr, .L112+40
	strb	r3, [r4, #48]
	add	r3, lr, #48
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	ldr	ip, [r4, #28]
	stm	lr, {r0, r1, r2, r3}
	b	.L70
.L111:
	ldr	r3, [r4, #32]
	cmp	r3, #0
	mov	r3, #1
	streq	r3, [r4, #68]
	strne	r3, [r4, #72]
	mov	r3, #3
	b	.L63
.L67:
	mov	r2, #0
	ldr	ip, .L112+40
	add	r3, ip, #96
	str	r2, [r4]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	b	.L42
.L113:
	.align	2
.L112:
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
	ldr	r3, .L130
	ldrh	ip, [r3]
	tst	ip, #8
	beq	.L124
	ldr	r3, .L130+4
	ldrh	r3, [r3]
	ands	r3, r3, #8
	bne	.L124
	str	lr, [sp, #-4]!
	ldr	lr, .L130+8
	ldr	r1, .L130+12
	add	r2, lr, #80
	str	r3, [r1]
	ldm	r2, {r0, r1, r2, r3}
	tst	ip, #4
	stm	lr, {r0, r1, r2, r3}
	beq	.L114
	ldr	r3, .L130+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L130+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L114:
	ldr	lr, [sp], #4
	bx	lr
.L124:
	tst	ip, #4
	bxeq	lr
	ldr	r3, .L130+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L130+8
	addeq	r3, ip, #16
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
	bx	lr
.L131:
	.align	2
.L130:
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
	ldr	r3, .L137
	ldrh	r3, [r3]
	tst	r3, #4
	bxeq	lr
	ldr	r3, .L137+4
	ldrh	r3, [r3]
	tst	r3, #4
	bxne	lr
	mov	r1, #1
	ldr	ip, .L137+8
	ldr	r2, .L137+12
	add	r3, ip, #48
	str	r1, [r2]
	ldm	r3, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	bx	lr
.L138:
	.align	2
.L137:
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
	ldr	r3, .L148
	ldrh	r3, [r3]
	tst	r3, #8
	bxeq	lr
	ldr	r3, .L148+4
	ldrh	ip, [r3]
	ands	ip, ip, #8
	bxne	lr
	str	lr, [sp, #-4]!
	ldr	lr, .L148+8
	add	r3, lr, #16
	ldm	r3, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r3, .L148+12
	strb	ip, [r3, #48]
	str	ip, [r3, #84]
	str	ip, [r3, #68]
	str	ip, [r3, #72]
	str	ip, [r3, #76]
	str	ip, [r3, #80]
	ldr	lr, [sp], #4
	bx	lr
.L149:
	.align	2
.L148:
	.word	oldButtons
	.word	buttons
	.word	.LANCHOR1
	.word	.LANCHOR0
	.size	doWin, .-doWin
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
	push	{r4, r5, lr}
	sub	sp, sp, #12
	str	r3, [sp]
	str	r3, [sp, #4]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #255
	beq	.L151
	mov	r1, #1
	ldr	r3, .L163
	ldr	r0, .L163+4
	strb	r1, [sp]
	add	r2, sp, #3
.L152:
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	cmp	r3, r0
	strb	r1, [r2, #1]!
	bne	.L152
	ldrb	r2, [sp]	@ zero_extendqisi2
	ldr	r1, .L163+8
	ldr	r3, [sp, #4]
	cmp	r2, #0
	strb	r2, [r1, #88]
	str	r3, [r1, #92]
	beq	.L153
	str	r3, [r1, #96]
.L154:
	mov	lr, #1
	mov	r5, #67108864
	mov	r1, #5888
	mov	r2, #0
	mov	ip, #128
	ldr	r3, .L163+12
	strh	lr, [r3, #8]	@ movhi
	strh	r1, [r5]	@ movhi
	strh	r2, [r5, #128]	@ movhi
	ldrh	r2, [r3]
	orr	r2, r2, lr
	strh	r2, [r3]	@ movhi
	ldr	r0, .L163+16
	ldrh	r3, [r5, #4]
	strh	ip, [r5, #132]	@ movhi
	ldr	r1, .L163+20
	strh	r0, [r5, #130]	@ movhi
	ldr	r0, .L163+24
	orr	r3, r3, #8
	ldr	r4, .L163+28
	strh	r3, [r5, #4]	@ movhi
	mov	r2, #83886080
	str	r0, [r1, #4092]
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L163+32
	mov	lr, pc
	bx	r4
	mov	r3, #5632
	mov	r0, #3
	ldr	r2, .L163+36
	ldr	r1, .L163+40
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L163+44
	mov	lr, pc
	bx	r4
	mov	ip, #8
	mov	r3, #848
	strh	ip, [r5, #8]	@ movhi
	mov	r0, #3
	ldr	r2, .L163+48
	ldr	r1, .L163+52
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L163+56
	ldr	r1, .L163+60
	mov	lr, pc
	bx	r4
	mov	ip, #268
	mov	r3, #272
	strh	ip, [r5, #10]	@ movhi
	mov	r0, #3
	ldr	r2, .L163+64
	ldr	r1, .L163+68
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L163+72
	ldr	r1, .L163+76
	mov	lr, pc
	bx	r4
	mov	ip, #516
	mov	r3, #256
	strh	ip, [r5, #12]	@ movhi
	mov	r0, #3
	ldr	r2, .L163+80
	ldr	r1, .L163+84
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L163+88
	ldr	r1, .L163+92
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L163+96
	mov	lr, pc
	bx	r3
	ldr	r3, .L163+100
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L163+104
	mov	lr, pc
	bx	r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	bx	lr
.L151:
	ldr	r1, .L163+8
	strb	r3, [r1, #88]
.L153:
	mov	ip, #0
	mov	lr, #234881024
	mov	r4, #1
	mov	r2, sp
	str	ip, [sp]
	str	ip, [r1, #92]
	ldr	r3, .L163
	ldr	r0, .L163+4
	strb	r4, [lr]
.L155:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strb	r1, [r3], #1
	cmp	r3, r0
	bne	.L155
	b	.L154
.L164:
	.align	2
.L163:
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
	ldr	r1, .L169+8
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	strh	r3, [r1, #6]	@ movhi
	str	r3, [r2, #208]
	ldrh	r1, [r2, #130]
	orr	r1, r1, #32768
	ldr	ip, .L169+12
	strh	r1, [r2, #130]	@ movhi
	cmp	r0, r3
	ldrh	r8, [ip, #8]
	strh	r3, [ip, #8]	@ movhi
	bne	.L166
	ldr	r2, .L169+16
	ldr	r3, .L169+20
	ldr	r5, .L169+24
	ldr	r0, [r2]
	ldr	r4, [r3]
	ldr	r6, .L169+28
	mov	lr, pc
	bx	r5
	adr	r3, .L169
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	mov	lr, pc
	bx	r5
	ldr	r5, .L169+32
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r5
	ldr	r3, .L169+36
	mov	r5, r0
	mov	r6, r1
	mov	r0, #16777216
	mov	r1, r4
	mov	lr, pc
	bx	r3
	ldr	r7, .L169+40
	rsb	r4, r0, #65536
.L167:
	mov	r1, r6
	mov	r0, r5
	ldr	r3, .L169+44
	mov	lr, pc
	bx	r3
	mov	r9, #128
	mov	lr, r0
	ldr	r5, .L169+48
	ldr	ip, .L169+8
	lsl	r1, r4, #16
	lsr	r1, r1, #16
	str	r4, [r5, #104]
	mov	r3, #910163968
	strh	r1, [ip, #4]	@ movhi
	ldr	r2, .L169+52
	strh	r9, [ip, #6]	@ movhi
	mov	r1, r7
	ldr	r6, .L169+56
	mov	r0, #2
	str	lr, [r5, #100]
	str	r7, [r5, #108]
	mov	lr, pc
	bx	r6
	ldr	r3, [r5, #116]
	ldr	r2, .L169+12
	strh	r8, [r2, #8]	@ movhi
	str	r3, [r5, #112]
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L166:
	ldr	r2, .L169+60
	ldr	r3, .L169+64
	ldr	r5, .L169+24
	ldr	r0, [r2]
	ldr	r4, [r3]
	ldr	r6, .L169+28
	mov	lr, pc
	bx	r5
	adr	r3, .L169
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	mov	lr, pc
	bx	r5
	ldr	r5, .L169+32
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r5
	ldr	r3, .L169+36
	mov	r5, r0
	mov	r6, r1
	mov	r0, #16777216
	mov	r1, r4
	mov	lr, pc
	bx	r3
	ldr	r7, .L169+68
	rsb	r4, r0, #65536
	b	.L167
.L170:
	.align	3
.L169:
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
	ldr	r2, .L179+8
	ldr	r0, .L179+12
	ldr	r1, .L179+16
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrh	r5, [r2, #8]
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r0, #2]	@ movhi
	ldr	r3, [r1]
	cmp	r3, #2
	beq	.L172
	ldr	r2, .L179+20
	ldr	r3, .L179+24
	ldr	r4, .L179+28
	ldr	r0, [r2]
	ldr	r8, [r3]
	ldr	r6, .L179+32
	mov	lr, pc
	bx	r4
	adr	r3, .L179
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r6
	mov	r6, r0
	mov	r0, r8
	mov	r7, r1
	mov	lr, pc
	bx	r4
	ldr	r4, .L179+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	mov	lr, pc
	bx	r4
	ldr	r3, .L179+40
	mov	lr, pc
	bx	r3
	mov	r1, r8
	ldr	r3, .L179+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r4, .L179+48
	ldr	r1, .L179+52
	rsb	r3, r0, #65536
.L173:
	mov	lr, #128
	ldr	ip, .L179+12
	lsl	r2, r3, #16
	lsr	r2, r2, #16
	str	r6, [r4, #120]
	str	r3, [r4, #124]
	str	r1, [r4, #128]
	mov	r3, #910163968
	strh	r2, [ip]	@ movhi
	ldr	r6, .L179+56
	ldr	r2, .L179+60
	strh	lr, [ip, #2]	@ movhi
	mov	r0, #1
	mov	lr, pc
	bx	r6
	ldr	r2, [r4, #116]
	ldr	r3, .L179+8
	str	r2, [r4, #132]
	strh	r5, [r3, #8]	@ movhi
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L172:
	ldr	r4, .L179+48
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L177
	cmp	r3, #3
	beq	.L178
	ldr	r2, .L179+64
	ldr	r3, .L179+68
	ldr	r6, .L179+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L179+32
	mov	lr, pc
	bx	r6
	adr	r3, .L179
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L179+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L179+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L179+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L179+72
	rsb	r3, r0, #65536
	b	.L173
.L178:
	ldr	r2, .L179+76
	ldr	r3, .L179+80
	ldr	r6, .L179+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L179+32
	mov	lr, pc
	bx	r6
	adr	r3, .L179
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L179+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L179+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L179+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L179+84
	rsb	r3, r0, #65536
	b	.L173
.L177:
	ldr	r2, .L179+88
	ldr	r3, .L179+92
	ldr	r6, .L179+28
	ldr	r0, [r2]
	ldr	r9, [r3]
	ldr	r7, .L179+32
	mov	lr, pc
	bx	r6
	adr	r3, .L179
	ldmia	r3, {r2-r3}
	mov	lr, pc
	bx	r7
	mov	r7, r0
	mov	r0, r9
	mov	r8, r1
	mov	lr, pc
	bx	r6
	ldr	r6, .L179+36
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r8
	mov	lr, pc
	bx	r6
	ldr	r3, .L179+40
	mov	lr, pc
	bx	r3
	mov	r1, r9
	ldr	r3, .L179+44
	mov	r6, r0
	mov	r0, #16777216
	mov	lr, pc
	bx	r3
	ldr	r1, .L179+96
	rsb	r3, r0, #65536
	b	.L173
.L180:
	.align	3
.L179:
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
	ldr	r3, .L189
	ldrh	r1, [r3, #2]
	tst	r1, #1
	push	{r4, lr}
	strh	r2, [r3, #8]	@ movhi
	beq	.L183
	ldr	r3, .L189+4
	ldr	r2, [r3, #116]
	ldr	r1, [r3, #132]
	add	r2, r2, #1
	ldr	r0, [r3, #120]
	sub	r1, r2, r1
	cmp	r1, r0
	str	r2, [r3, #116]
	bge	.L187
	ldr	r2, [r3, #100]
	cmp	r2, #0
	ble	.L183
.L188:
	add	r0, r3, #116
	ldmda	r0, {r0, r1}
	sub	r1, r1, r0
	cmp	r2, r1
	bgt	.L183
	mov	r1, #0
	mov	r2, #67108864
	ldr	r0, .L189+8
	strh	r1, [r0, #6]	@ movhi
	str	r1, [r2, #208]
	str	r1, [r3, #100]
	ldrh	r3, [r2, #130]
	orr	r3, r3, #32768
	strh	r3, [r2, #130]	@ movhi
.L183:
	mov	r1, #1
	ldr	r3, .L189
	ldrh	r2, [r3, #2]
	strh	r1, [r3, #8]	@ movhi
	strh	r2, [r3, #2]	@ movhi
	pop	{r4, lr}
	bx	lr
.L187:
	bl	playMusic
	ldr	r3, .L189+4
	ldr	r2, [r3, #100]
	cmp	r2, #0
	bgt	.L188
	b	.L183
.L190:
	.align	2
.L189:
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
	push	{r4, r5, r6, lr}
	ldr	r4, .L205
	ldr	r3, .L205+4
	sub	sp, sp, #16
	mov	lr, pc
	bx	r3
	ldrb	r5, [r4, #48]	@ zero_extendqisi2
	cmp	r5, #1
	mov	r3, #256
	mov	r2, #83886080
	beq	.L201
	cmp	r5, #3
	beq	.L202
	ldr	r5, .L205+8
	mov	r0, #3
	ldr	r1, .L205+12
	mov	lr, pc
	bx	r5
	mov	r3, #656
	mov	r0, #3
	ldr	r2, .L205+16
	ldr	r1, .L205+20
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L205+24
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L205+28
	ldr	r1, .L205+32
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L205+36
	ldr	r1, .L205+40
	mov	lr, pc
	bx	r5
.L193:
	mov	r3, #67108864
	mov	r0, #4608
	ldr	r2, .L205+44
	ldr	r5, .L205+48
	strh	r0, [r3]	@ movhi
	strh	r2, [r3, #10]	@ movhi
	ldrh	r2, [r5]
	strh	r2, [r3, #20]	@ movhi
	mov	r2, #0
	ldr	r0, .L205+52
	ldrh	ip, [r0]
	ldr	r1, .L205+28
	strh	ip, [r3, #22]	@ movhi
	ldrh	ip, [r1, #34]
	str	ip, [r4, #136]
	ldrh	ip, [r1, #44]
	ldrh	r1, [r1, #46]
	str	ip, [r4, #140]
	str	r1, [r4, #144]
	strh	r2, [r3, #8]	@ movhi
	strh	r2, [r3, #16]	@ movhi
	strh	r2, [r3, #18]	@ movhi
	ldr	r3, [r4]
	cmp	r3, r2
	str	r2, [r4, #148]
	beq	.L203
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L203:
	str	r3, [sp, #12]
	bl	playMusic
	mov	r2, #52
	ldr	r0, .L205+52
	mov	r1, #36
	str	r2, [r0]
	mov	r2, #60
	ldr	r3, [sp, #12]
	str	r3, [r4, #156]
	str	r3, [r4, #160]
	str	r3, [r4, #164]
	str	r3, [r4, #168]
	str	r3, [r4, #172]
	ldr	r3, .L205+56
	str	r1, [r5]
	str	r2, [r4, #152]
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L204
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L205+60
	mov	lr, pc
	bx	r3
.L197:
	ldr	r3, .L205+64
	mov	lr, pc
	bx	r3
	ldr	r3, .L205+68
	mov	lr, pc
	bx	r3
	mov	ip, #5
	ldr	r2, [r4, #84]
	mov	r1, #16
	str	ip, [sp]
	mov	r3, #6
	mov	r0, #196
	ldr	r5, .L205+72
	mov	lr, pc
	bx	r5
	mov	r0, #0
	ldr	r3, .L205+76
	mov	lr, pc
	bx	r3
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	lr
.L202:
	ldr	ip, .L205+8
	mov	r0, r5
	ldr	r1, .L205+80
	mov	r6, ip
	mov	lr, pc
	bx	ip
	mov	r0, r5
	mov	r3, #400
	ldr	r2, .L205+16
	ldr	r1, .L205+84
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #4096
	mov	r2, #100663296
	ldr	r1, .L205+88
	mov	lr, pc
	bx	r6
	mov	r0, r5
	mov	r3, #256
	ldr	r2, .L205+28
	ldr	r1, .L205+92
	mov	lr, pc
	bx	r6
	mov	r3, #16384
	mov	r0, r5
	ldr	r2, .L205+36
	ldr	r1, .L205+96
	mov	lr, pc
	bx	r6
	b	.L193
.L201:
	ldr	r5, .L205+8
	mov	r0, #3
	ldr	r1, .L205+100
	mov	lr, pc
	bx	r5
	mov	r3, #400
	mov	r0, #3
	ldr	r2, .L205+16
	ldr	r1, .L205+104
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L205+108
	mov	lr, pc
	bx	r5
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L205+28
	ldr	r1, .L205+112
	mov	lr, pc
	bx	r5
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L205+36
	ldr	r1, .L205+116
	mov	lr, pc
	bx	r5
	b	.L193
.L204:
	mov	r0, #2
	ldr	r3, .L205+60
	mov	lr, pc
	bx	r3
	b	.L197
.L206:
	.align	2
.L205:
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r5, .L299
	ldrh	r3, [r5]
	tst	r3, #4
	sub	sp, sp, #20
	beq	.L208
	ldr	r3, .L299+4
	ldrh	r3, [r3]
	tst	r3, #4
	ldreq	ip, .L299+8
	addeq	r3, ip, #64
	ldmeq	r3, {r0, r1, r2, r3}
	stmeq	ip, {r0, r1, r2, r3}
.L208:
	ldr	r4, .L299+12
	ldr	r0, [r4, #176]
	cmp	r0, #0
	movgt	r0, #0
	movle	r0, #1
	ldr	r3, .L299+16
	mov	lr, pc
	bx	r3
	ldrb	r0, [r4, #48]	@ zero_extendqisi2
	cmp	r0, #1
	beq	.L290
	cmp	r0, #3
	movne	r0, #4
	ldr	r3, .L299+20
	mov	lr, pc
	bx	r3
.L210:
	ldr	r3, .L299+24
	mov	lr, pc
	bx	r3
	ldrh	r3, [r5]
	tst	r3, #1
	beq	.L212
	ldr	r3, .L299+4
	ldrh	r3, [r3]
	tst	r3, #1
	bne	.L212
	ldr	r3, [r4, #172]
	cmp	r3, #0
	ble	.L291
.L287:
	ldr	r3, [r4, #180]
	cmp	r3, #0
	bne	.L222
.L220:
	mov	r2, #992
	mov	r0, #1
	ldr	r3, .L299+28
.L288:
	strh	r2, [r3, #34]	@ movhi
	strh	r2, [r3, #44]	@ movhi
	strh	r2, [r3, #46]	@ movhi
	ldr	r1, .L299+32
	mov	lr, pc
	bx	r1
	ldrh	r3, [r5]
	tst	r3, #512
	bne	.L282
.L289:
	ldr	r6, .L299+36
	ldr	r5, .L299+40
.L225:
	ldr	r3, .L299+44
	mov	lr, pc
	bx	r3
	ldrb	r7, [r4, #48]	@ zero_extendqisi2
	cmp	r7, #1
	beq	.L292
	cmp	r7, #3
	beq	.L293
	mov	r0, #4
	ldr	r3, .L299+48
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L299+52
	mov	lr, pc
	bx	r3
	mov	r0, #4
	ldr	r3, .L299+56
	mov	lr, pc
	bx	r3
.L228:
	ldr	r3, .L299+60
	mov	lr, pc
	bx	r3
	mov	r2, #5
	str	r2, [sp]
	mov	r3, #6
	mov	r0, #196
	mov	r1, #16
	ldr	r7, .L299+64
	ldr	r2, [r4, #84]
	mov	lr, pc
	bx	r7
	ldr	r0, [r4, #168]
	cmp	r0, #59
	ldr	r3, [r4, #156]
	beq	.L294
.L230:
	cmp	r3, #0
	ble	.L231
	ldr	r2, [r4, #184]
	rsb	r1, r3, #100
	cmp	r1, r2
	ldr	r2, [r4, #84]
	bgt	.L232
	ldr	r1, [r4, #68]
	cmp	r1, #0
	add	r1, r2, #5
	str	r1, [r4, #84]
	moveq	r2, r1
	mov	r1, #0
	addne	r2, r2, #6
	strne	r2, [r4, #84]
	str	r1, [r4, #184]
.L232:
	cmp	r3, #100
	movgt	r3, #100
	strgt	r3, [r4, #156]
.L236:
	ldr	r1, .L299+68
	cmp	r2, r1
	ldrge	r2, .L299+72
	strge	r2, [r4, #84]
	ldr	r2, [r4, #160]
	cmp	r2, r3
	addlt	r3, r2, #1
	blt	.L240
	subgt	r3, r2, #1
.L240:
	ldr	r2, [r4, #152]
	cmp	r2, #0
	str	r3, [r4, #160]
	blt	.L295
	ldr	r2, [r4, #176]
	ldr	r1, [r4, #184]
	adds	r2, r2, #1
	and	r2, r2, #1
	ldr	ip, .L299+76
	rsbmi	r2, r2, #0
	add	r1, r1, #1
	str	r2, [r4, #176]
	smull	r2, ip, r1, ip
	add	r3, r0, #1
	ldr	r0, .L299+80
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
	str	r3, [r4, #168]
	ldr	r3, [r4, #172]
	cmp	r3, #0
	subgt	r3, r3, #1
	strgt	r3, [r4, #172]
	ldr	r3, .L299+84
	str	r1, [r4, #184]
	ldr	r7, .L299+88
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r0, #3
	ldr	r1, .L299+92
	mov	r2, #117440512
	mov	lr, pc
	bx	r7
	ldr	r3, [r4, #148]
	cmp	r3, #0
	ldrh	r0, [r6]
	ldrh	r1, [r5]
	beq	.L247
	mov	ip, #67108864
	ldr	r3, .L299+96
	ldr	r4, .L299+100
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
.L247:
	mov	r3, #67108864
	strh	r0, [r3, #20]	@ movhi
	strh	r1, [r3, #22]	@ movhi
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L291:
	ldr	r6, .L299+104
	ldr	r0, [r6, #16]
	ldr	r3, [r6]
	ldr	r1, [r6, #4]
	add	r0, r0, r0, lsr #31
	add	r0, r3, r0, asr #1
	ldr	r2, .L299+108
	mov	r3, #512
	ldr	r7, .L299+112
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L217
	ldr	r3, [r6]
	ldr	r0, [r6, #16]
	ldr	r1, [r6, #4]
	add	r0, r0, r3
	ldr	r2, .L299+108
	mov	r3, #512
	add	r1, r1, #2
	sub	r0, r0, #1
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L217
	ldr	r1, [r6, #4]
	mov	r3, #512
	ldr	r2, .L299+108
	ldr	r0, [r6]
	add	r1, r1, #2
	mov	lr, pc
	bx	r7
	cmp	r0, #2
	beq	.L217
.L212:
	ldr	r3, [r4, #172]
	cmp	r3, #0
	bgt	.L287
	ldr	r3, [r4, #164]
	cmp	r3, #0
	bne	.L296
.L224:
	ldrh	r3, [r5]
	tst	r3, #512
	beq	.L289
.L282:
	ldr	r3, .L299+4
	ldrh	r3, [r3]
	ands	r3, r3, #512
	bne	.L289
	ldr	r2, [r4, #148]
	cmp	r2, #0
	moveq	r2, #1
	movne	r2, #0
	str	r2, [r4, #148]
	beq	.L297
	mov	r2, #67108864
	mov	r1, #4608
	ldr	r6, .L299+36
	strh	r1, [r2]	@ movhi
	ldr	r5, .L299+40
	strh	r3, [r2, #8]	@ movhi
	strh	r3, [r2, #16]	@ movhi
	strh	r3, [r2, #18]	@ movhi
	b	.L225
.L217:
	ldr	r3, [r6, #4]
	ldr	r1, .L299+116
	ldr	r2, [r6]
	add	r3, r3, #8
	smull	lr, ip, r1, r3
	smull	lr, r1, r2, r1
	asr	r3, r3, #31
	ldr	r0, .L299+96
	rsb	r3, r3, ip, asr #3
	asr	r2, r2, #31
	rsb	r2, r2, r1, asr #3
	add	r3, r3, r3, lsl #2
	ldr	r0, [r0]
	add	r3, r3, r2
	sub	r3, r3, #5
	cmp	r0, r3
	beq	.L298
	mov	r0, #1
	bl	playSFX
	ldr	r1, [r4, #72]
	ldr	r3, [r4, #156]
	cmp	r1, #0
	sub	r2, r3, #25
	subne	r3, r3, #35
	str	r2, [r4, #156]
	mov	r2, #60
	strne	r3, [r4, #156]
	mov	r3, #1
	str	r2, [r4, #172]
	str	r3, [r4, #180]
	str	r3, [r4, #164]
.L222:
	mov	r2, #31
	mov	r0, #2
	ldr	r3, .L299+28
	b	.L288
.L231:
	cmp	r3, #0
	movne	r3, #0
	ldr	r2, [r4, #84]
	strne	r3, [r4, #156]
	mov	r3, #0
	b	.L236
.L294:
	ldr	r2, [r4, #152]
	cmp	r3, #0
	sub	r2, r2, #1
	str	r2, [r4, #152]
	ble	.L231
	sub	r3, r3, #2
	str	r3, [r4, #156]
	b	.L230
.L293:
	mov	r0, r7
	ldr	r3, .L299+48
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L299+52
	mov	lr, pc
	bx	r3
	mov	r0, r7
	ldr	r3, .L299+56
	mov	lr, pc
	bx	r3
	b	.L228
.L292:
	mov	r0, #2
	ldr	r3, .L299+48
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L299+52
	mov	lr, pc
	bx	r3
	mov	r0, #2
	ldr	r3, .L299+56
	mov	lr, pc
	bx	r3
	b	.L228
.L290:
	mov	r0, #2
	ldr	r3, .L299+20
	mov	lr, pc
	bx	r3
	b	.L210
.L297:
	ldr	r5, .L299+88
	mov	r3, #144
	mov	r0, #3
	ldr	r2, .L299+120
	ldr	r1, .L299+124
	mov	lr, pc
	bx	r5
	mov	r3, #4096
	mov	r0, #3
	ldr	r2, .L299+128
	ldr	r1, .L299+132
	mov	lr, pc
	bx	r5
	mov	r1, #67108864
	mov	lr, #4864
	ldr	r3, .L299+96
	ldr	r2, .L299+136
	ldr	r3, [r3]
	ldr	r7, .L299+100
	ldr	r6, .L299+36
	ldr	r5, .L299+40
	ldr	ip, [r6]
	ldr	r0, [r5]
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
	b	.L225
.L295:
	mov	lr, #0
	str	lr, [r5]
	mov	r5, #67108864
	ldr	ip, .L299+8
	add	r3, ip, #80
	ldm	r3, {r0, r1, r2, r3}
	str	lr, [r6]
	stm	ip, {r0, r1, r2, r3}
	ldr	r6, .L299+140
	strh	lr, [r5, #20]	@ movhi
	strh	lr, [r5, #22]	@ movhi
	mov	lr, pc
	bx	r6
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cmp	r3, #1
	moveq	r3, #2
	strbeq	r3, [r4, #48]
	beq	.L243
	cmp	r3, #3
	moveq	r3, #4
	strbeq	r3, [r4, #48]
	beq	.L243
	mov	r2, #6
	ldr	r3, [r4, #84]
	ldr	r1, [r4, #96]
	cmp	r3, r1
	strb	r2, [r4, #48]
	ble	.L243
	mov	r1, #234881024
	mov	ip, #1
	str	r3, [sp, #12]
	str	r3, [r4, #96]
	str	r3, [r4, #92]
	ldr	r0, .L299+144
	ldr	r3, .L299+148
	strb	ip, [r1]
	add	r2, sp, #12
.L245:
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	strb	r1, [r3], #1
	cmp	r3, r0
	bne	.L245
.L243:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	playMusic
.L296:
	mov	r0, #0
	ldr	r2, [r4, #136]
	ldr	r3, .L299+28
	strh	r2, [r3, #34]	@ movhi
	ldr	r2, [r4, #140]
	strh	r2, [r3, #44]	@ movhi
	ldr	r2, [r4, #144]
	strh	r2, [r3, #46]	@ movhi
	ldr	r3, .L299+32
	str	r0, [r4, #164]
	mov	lr, pc
	bx	r3
	b	.L224
.L298:
	mov	r0, #0
	bl	playSFX
	ldr	r1, [r4, #72]
	ldr	r3, [r4, #156]
	cmp	r1, #0
	add	r2, r3, #50
	addne	r3, r3, #60
	str	r2, [r4, #156]
	strne	r3, [r4, #156]
	ldr	r3, [r4, #76]
	cmp	r3, #0
	ldrne	r3, [r4, #156]
	addne	r3, r3, #10
	strne	r3, [r4, #156]
	ldr	r3, .L299+152
	mov	lr, pc
	bx	r3
	mov	r1, #0
	mov	r2, #1
	mov	r3, #60
	str	r1, [r4, #180]
	str	r2, [r4, #164]
	str	r3, [r4, #172]
	b	.L220
.L300:
	.align	2
.L299:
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
	mov	r5, #67108864
	sub	sp, sp, #12
	strh	r3, [r5]	@ movhi
	bl	playMusic
	ldr	r4, .L303
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L303+4
	mov	lr, pc
	bx	r4
	ldr	r6, .L303+8
	mov	r3, #6144
	mov	r0, #3
	ldr	r2, .L303+12
	ldr	r1, .L303+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L303+20
	mov	lr, pc
	bx	r4
	mov	r2, r6
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L303+24
	mov	lr, pc
	bx	r4
	mov	r0, #3
	ldr	r2, .L303+28
	ldr	r1, .L303+32
	mov	r3, #16384
	mov	lr, pc
	bx	r4
	ldr	r3, .L303+36
	mov	lr, pc
	bx	r3
	mov	r3, #0
	mov	lr, #8
	mov	ip, #5
	ldr	r2, .L303+40
	ldr	r2, [r2, #96]
	strh	lr, [r5, #8]	@ movhi
	strh	r3, [r5, #16]	@ movhi
	strh	r3, [r5, #18]	@ movhi
	ldrh	lr, [r6]
	mov	r1, #88
	strh	lr, [r6, #4]	@ movhi
	mov	r0, #92
	str	ip, [sp]
	ldr	r7, .L303+44
	mov	lr, pc
	bx	r7
	ldr	r3, .L303+48
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L303+52
	mov	lr, pc
	bx	r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L304:
	.align	2
.L303:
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
	ldr	r2, .L306
	ldr	r3, .L306+4
	ldr	ip, .L306+8
	str	ip, [r3, #4092]
	ldrh	r3, [r2]
	orr	r3, r3, r0
	strh	r3, [r2]	@ movhi
	ldrh	r3, [r1, #4]
	orr	r3, r3, #8
	strh	r0, [r2, #8]	@ movhi
	strh	r3, [r1, #4]	@ movhi
	bx	lr
.L307:
	.align	2
.L306:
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
	ldr	r3, .L318
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L317
.L314:
	ldr	r3, [r3, #12]
	bx	r3	@ indirect register sibling call
.L317:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L314
	push	{r4, lr}
	mov	lr, pc
	bx	r2
	mov	r2, #1
	ldr	r3, .L318
	strb	r2, [r3, #4]
	ldr	r3, [r3, #12]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L319:
	.align	2
.L318:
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
	.type	score, %object
	.size	score, 4
score:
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
