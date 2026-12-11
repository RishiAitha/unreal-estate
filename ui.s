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
	.file	"ui.c"
	.text
	.align	2
	.global	initializeUI
	.syntax unified
	.arm
	.type	initializeUI, %function
initializeUI:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r0, #64
	mov	r1, #64
	ldr	r3, .L4
	push	{r4, r5, lr}
	str	r0, [r3, #16]
	str	r1, [r3, #20]
	str	r0, [r3, #64]
	str	r1, [r3, #68]
	str	r0, [r3, #112]
	str	r1, [r3, #116]
	mov	r0, #192
	mov	r1, #24
	mov	r2, #22
	str	r0, [r3, #144]
	str	r1, [r3, #148]
	str	r0, [r3, #192]
	str	r1, [r3, #196]
	str	r0, [r3, #240]
	str	r1, [r3, #244]
	mov	r0, #194
	mov	r1, #48
	mov	ip, #20
	strb	r2, [r3, #140]
	mov	r2, #4
	str	r0, [r3, #288]
	str	r1, [r3, #292]
	str	r0, [r3, #336]
	str	r1, [r3, #340]
	str	r0, [r3, #384]
	str	r1, [r3, #388]
	mov	r4, #192
	mov	r0, #32
	mov	r1, #64
	mov	r5, #0
	strb	ip, [r3, #44]
	strb	r2, [r3, #284]
	mov	ip, #21
	mov	r2, #13
	stm	r3, {r4-r5}
	str	r0, [r3, #304]
	str	r1, [r3, #308]
	str	r0, [r3, #352]
	str	r1, [r3, #356]
	str	r0, [r3, #400]
	str	r1, [r3, #404]
	mov	r4, #192
	mov	r5, #64
	mov	r1, #2
	mov	lr, #14
	strb	ip, [r3, #92]
	strb	r2, [r3, #380]
	mov	ip, #12
	mov	r2, #3
	mov	r0, #64
	str	r4, [r3, #48]
	str	r5, [r3, #52]
	strb	r1, [r3, #188]
	mov	r4, #192
	mov	r1, #32
	mov	r5, #128
	strb	lr, [r3, #428]
	strb	ip, [r3, #332]
	strb	r2, [r3, #236]
	str	r4, [r3, #96]
	str	r5, [r3, #100]
	str	r0, [r3, #160]
	str	r1, [r3, #164]
	str	r0, [r3, #208]
	str	r1, [r3, #212]
	str	r0, [r3, #256]
	str	r1, [r3, #260]
	pop	{r4, r5, lr}
	bx	lr
.L5:
	.align	2
.L4:
	.word	.LANCHOR0
	.size	initializeUI, .-initializeUI
	.align	2
	.global	updateUI
	.syntax unified
	.arm
	.type	updateUI, %function
updateUI:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L8
	ldr	r2, [r2]
	add	r1, r2, r2, lsl #2
	add	r2, r2, r1, lsl #1
	ldr	r0, .L8+4
	lsl	r2, r2, #2
	smull	r1, r0, r2, r0
	ldr	r3, .L8+8
	ldr	r3, [r3]
	ldr	ip, .L8+12
	rsb	r3, r3, r3, lsl #3
	lsl	r3, r3, #3
	push	{r4, lr}
	asr	r1, r2, #31
	add	r2, r0, r2
	smull	r4, r0, ip, r3
	asr	r3, r3, #31
	ldr	lr, .L8+16
	rsb	r2, r1, r2, asr #3
	sub	r3, r3, r0, asr #5
	add	r2, r2, #192
	add	r3, r3, #48
	str	r2, [lr, #192]
	str	r3, [lr, #340]
	pop	{r4, lr}
	bx	lr
.L9:
	.align	2
.L8:
	.word	timer
	.word	-2004318071
	.word	displayMult
	.word	1374389535
	.word	.LANCHOR0
	.size	updateUI, .-updateUI
	.align	2
	.global	drawUI
	.syntax unified
	.arm
	.type	drawUI, %function
drawUI:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, #792
	ldr	r1, .L18
	ldr	r3, .L18+4
	ldr	r6, .L18+8
	ldr	r5, .L18+12
	add	r4, r1, #144
.L11:
	ldrb	r0, [r1, #44]	@ zero_extendqisi2
	ldrb	lr, [r1, #4]	@ zero_extendqisi2
	ldr	r2, [r1], #48
	and	r2, r2, r6
	add	ip, r3, r0, lsl #3
	orr	r2, r2, r5
	lsl	r0, r0, #3
	cmp	r4, r1
	strh	lr, [r3, r0]	@ movhi
	strh	r2, [ip, #2]	@ movhi
	strh	r7, [ip, #4]	@ movhi
	bne	.L11
	mov	r2, #408
	ldr	ip, .L18+16
	ldr	r7, .L18+8
	ldr	r6, .L18+12
.L12:
	ldrb	r0, [ip, #44]	@ zero_extendqisi2
	ldrb	lr, [ip, #4]	@ zero_extendqisi2
	add	r4, r3, r0, lsl #3
	ldr	r1, [ip], #48
	add	r5, r2, #128
	strh	r2, [r4, #4]	@ movhi
	lsl	r2, r5, #16
	and	r1, r1, r7
	lsr	r2, r2, #16
	lsl	r0, r0, #3
	orr	lr, lr, #16384
	orr	r1, r1, r6
	cmp	r2, #792
	strh	lr, [r3, r0]	@ movhi
	strh	r1, [r4, #2]	@ movhi
	bne	.L12
	mov	r2, #712
	ldr	ip, .L18+20
	ldr	r7, .L18+24
	ldr	r6, .L18+8
	ldr	r5, .L18+12
.L13:
	ldrb	r0, [ip, #44]	@ zero_extendqisi2
	ldrb	lr, [ip, #4]	@ zero_extendqisi2
	add	r4, r3, r0, lsl #3
	ldr	r1, [ip], #48
	add	r8, r2, #4
	strh	r2, [r4, #4]	@ movhi
	lsl	r2, r8, #16
	and	r1, r1, r6
	lsr	r2, r2, #16
	lsl	r0, r0, #3
	orr	lr, lr, r7
	orr	r1, r1, r5
	cmp	r2, #724
	strh	lr, [r3, r0]	@ movhi
	strh	r1, [r4, #2]	@ movhi
	bne	.L13
	mov	r0, #16384
	mov	r1, #280
	mov	r2, #404
	ldr	ip, .L18+28
	strh	ip, [r3, #90]	@ movhi
	ldr	ip, .L18+32
	strh	ip, [r3, #8]	@ movhi
	ldr	ip, .L18+36
	strh	r0, [r3, #88]	@ movhi
	strh	ip, [r3, #10]	@ movhi
	strh	r1, [r3, #92]	@ movhi
	strh	r2, [r3, #12]	@ movhi
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L19:
	.align	2
.L18:
	.word	.LANCHOR0
	.word	shadowOAM
	.word	511
	.word	-16384
	.word	.LANCHOR0+144
	.word	.LANCHOR0+288
	.word	-32768
	.word	-16192
	.word	-32720
	.word	-16172
	.size	drawUI, .-drawUI
	.align	2
	.global	drawGuessFeedback
	.syntax unified
	.arm
	.type	drawGuessFeedback, %function
drawGuessFeedback:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	moveq	r2, #512
	ldrne	r3, .L23
	ldrne	r2, .L23+4
	lslne	r0, r0, #6
	addne	r0, r0, #212
	strhne	r2, [r3, #42]	@ movhi
	ldreq	r3, .L23
	ldrne	r2, .L23+8
	andne	r0, r0, #1020
	strhne	r0, [r3, #44]	@ movhi
	strh	r2, [r3, #40]	@ movhi
	bx	lr
.L24:
	.align	2
.L23:
	.word	shadowOAM
	.word	-32556
	.word	16479
	.size	drawGuessFeedback, .-drawGuessFeedback
	.align	2
	.global	drawButton
	.syntax unified
	.arm
	.type	drawButton, %function
drawButton:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsl	r0, r0, #23
	lsr	r0, r0, #23
	mvn	r0, r0, lsl #18
	mov	r2, #0
	mvn	r0, r0, lsr #18
	ldr	r3, .L26
	and	r1, r1, #255
	orr	r1, r1, #16384
	strh	r1, [r3, #8]	@ movhi
	strh	r2, [r3, #12]	@ movhi
	strh	r0, [r3, #10]	@ movhi
	bx	lr
.L27:
	.align	2
.L26:
	.word	shadowOAM
	.size	drawButton, .-drawButton
	.global	multDisplay
	.global	timerDisplay
	.global	sidebarPanels
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	sidebarPanels, %object
	.size	sidebarPanels, 144
sidebarPanels:
	.space	144
	.type	timerDisplay, %object
	.size	timerDisplay, 144
timerDisplay:
	.space	144
	.type	multDisplay, %object
	.size	multDisplay, 144
multDisplay:
	.space	144
	.ident	"GCC: (devkitARM) 15.2.0"
