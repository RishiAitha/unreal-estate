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
	@ link register save eliminated.
	mov	r0, #64
	mov	r1, #64
	ldr	r3, .L4
	str	fp, [sp, #-4]!
	mov	ip, #0
	mov	fp, #176
	mov	r2, #107
	str	r0, [r3, #16]
	str	r1, [r3, #20]
	str	r0, [r3, #64]
	str	r1, [r3, #68]
	str	r0, [r3, #112]
	str	r1, [r3, #116]
	mov	r0, #176
	mov	r1, #64
	stm	r3, {fp-ip}
	strb	r2, [r3, #44]
	mov	ip, #109
	mov	r2, #108
	str	r0, [r3, #48]
	str	r1, [r3, #52]
	mov	r0, #176
	mov	r1, #128
	strb	ip, [r3, #140]
	strb	r2, [r3, #92]
	str	r0, [r3, #96]
	str	r1, [r3, #100]
	ldr	fp, [sp], #4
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
	@ link register save eliminated.
	bx	lr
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
	push	{r4, r5, r6, r7, lr}
	mov	r7, #792
	ldr	r2, .L11
	ldr	ip, .L11+4
	ldr	r6, .L11+8
	ldr	r5, .L11+12
	add	r4, r2, #144
.L8:
	ldrb	r1, [r2, #44]	@ zero_extendqisi2
	ldrb	lr, [r2, #4]	@ zero_extendqisi2
	ldr	r3, [r2], #48
	and	r3, r3, r6
	add	r0, ip, r1, lsl #3
	orr	r3, r3, r5
	lsl	r1, r1, #3
	cmp	r4, r2
	strh	lr, [ip, r1]	@ movhi
	strh	r3, [r0, #2]	@ movhi
	strh	r7, [r0, #4]	@ movhi
	bne	.L8
	pop	{r4, r5, r6, r7, lr}
	bx	lr
.L12:
	.align	2
.L11:
	.word	.LANCHOR0
	.word	shadowOAM
	.word	511
	.word	-16384
	.size	drawUI, .-drawUI
	.global	sidebarPanels
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	sidebarPanels, %object
	.size	sidebarPanels, 144
sidebarPanels:
	.space	144
	.ident	"GCC: (devkitARM) 15.2.0"
