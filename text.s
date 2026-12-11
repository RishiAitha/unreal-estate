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
	.file	"text.c"
	.text
	.align	2
	.global	drawNumberSprites
	.syntax unified
	.arm
	.type	drawNumberSprites, %function
drawNumberSprites:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	fp, sp, #36
	ldr	r5, [fp, #4]
	lsl	r7, r5, #2
	mov	r9, r1
	add	r1, r7, #7
	bic	r1, r1, #7
	sub	sp, sp, r1
	cmp	r5, #0
	mov	r8, r0
	mov	r10, r3
	mov	r4, sp
	mov	r6, r2
	ble	.L2
	mov	r2, r7
	mov	r1, #0
	mov	r0, sp
	ldr	r3, .L14
	mov	lr, pc
	bx	r3
	cmp	r6, #0
	beq	.L4
.L3:
	ldr	r0, .L14+4
	add	r2, r4, r7
.L5:
	smull	ip, r1, r0, r6
	asr	ip, r6, #31
	rsb	ip, ip, r1, asr #2
	add	r1, ip, ip, lsl #2
	sub	r1, r6, r1, lsl #1
	subs	r6, ip, #0
	str	r1, [r2, #-4]!
	bne	.L5
	cmp	r5, #0
	ble	.L1
.L4:
	lsl	r0, r8, #16
	lsr	r0, r0, #16
	ldr	r2, .L14+8
	add	r5, r0, r5, lsl #3
	lsl	r5, r5, #16
	ldr	r7, .L14+12
	ldr	r6, .L14+16
	and	lr, r9, #255
	add	r3, r2, r10, lsl #3
	sub	r4, r4, #4
	lsr	r5, r5, #16
.L8:
	ldr	r2, [r4, #4]!
	add	ip, r0, #8
	and	r1, r0, r7
	lsl	r0, ip, #16
	add	r2, r2, #211
	lsr	r0, r0, #16
	and	r2, r2, r6
	cmp	r0, r5
	strh	lr, [r3]	@ movhi
	strh	r1, [r3, #2]	@ movhi
	strh	r2, [r3, #4]	@ movhi
	add	r3, r3, #8
	bne	.L8
.L1:
	sub	sp, fp, #36
	@ sp needed
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L2:
	cmp	r2, #0
	bne	.L3
	b	.L1
.L15:
	.align	2
.L14:
	.word	memset
	.word	1717986919
	.word	shadowOAM
	.word	511
	.word	1023
	.size	drawNumberSprites, .-drawNumberSprites
	.align	2
	.global	drawDialogue
	.syntax unified
	.arm
	.type	drawDialogue, %function
drawDialogue:
	@ Function supports interworking.
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #12
	ldr	r5, [sp, #48]
	cmp	r5, #0
	ble	.L16
	sub	r8, r2, #1
	mov	r7, r1
	mov	r6, r0
	mov	fp, r8
	str	r3, [sp, #4]
	ldr	r10, .L31
	ldr	r9, .L31+4
	add	r5, r5, r8
	rsb	r4, r2, #1
.L26:
	add	r0, r4, fp
	ldr	r1, [sp, #4]
	mov	lr, pc
	bx	r10
	ldrb	r8, [fp, #1]!	@ zero_extendqisi2
	sub	r2, r8, #32
	add	r0, r0, r7
	add	r1, r1, r6
	cmp	r2, #58
	bhi	.L18
	ldrb	r2, [r9, r2]
	add	pc, pc, r2, lsl #2
.Lrtx20:
	nop
	.section	.rodata
.L20:
	.byte	(.L25-.Lrtx20-4)/4
	.byte	(.L28-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L23-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L22-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L21-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L18-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.byte	(.L19-.Lrtx20-4)/4
	.text
	.p2align 2
.L19:
	ldr	r3, .L31+8
	umull	r2, r3, r8, r3
	ldr	r2, .L31+8
	sub	ip, r8, #65
	umull	lr, r2, ip, r2
	lsr	r2, r2, #2
	add	lr, r2, r2, lsl #1
	lsr	r8, r3, #2
	add	r2, r2, lr, lsl #2
	add	r8, r8, #15
	sub	ip, ip, r2
	add	ip, ip, r8, lsl #5
	lsl	r8, ip, #1
.L24:
	ldr	r3, [sp, #52]
	add	r1, r1, r0, lsl #5
	ldrh	r2, [r3, r8]
	lsl	r1, r1, #1
	add	r1, r1, #100663296
	cmp	fp, r5
	strh	r2, [r1]	@ movhi
	bne	.L26
.L16:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L21:
	ldr	r2, .L31+8
	sub	r8, r8, #22
	umull	ip, r2, r8, r2
	lsr	r2, r2, #2
	add	ip, r2, r2, lsl #1
	add	r2, r2, ip, lsl #2
	sub	r8, r8, r2
	add	r8, r8, #704
	lsl	r8, r8, #1
	b	.L24
.L18:
	ldr	r2, .L31+8
	umull	ip, r2, r8, r2
	lsr	r2, r2, #2
	add	ip, r2, r2, lsl #1
	add	ip, r2, ip, lsl #2
	sub	r8, r8, ip
	add	r2, r2, #20
	add	r8, r8, r2, lsl #5
	lsl	r8, r8, #1
	b	.L24
.L22:
	ldr	r8, .L31+12
	b	.L24
.L23:
	ldr	r8, .L31+16
	b	.L24
.L28:
	ldr	r8, .L31+20
	b	.L24
.L25:
	mov	r8, #1216
	b	.L24
.L32:
	.align	2
.L31:
	.word	__aeabi_idivmod
	.word	.L20
	.word	1321528399
	.word	1432
	.word	1430
	.word	1428
	.size	drawDialogue, .-drawDialogue
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"                                                   "
	.ascii	"                                                   "
	.ascii	"                                                   "
	.ascii	"                                  \000"
	.text
	.align	2
	.global	clearDialogue
	.syntax unified
	.arm
	.type	clearDialogue, %function
clearDialogue:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r1, #2
	mov	r0, #187
	str	lr, [sp, #-4]!
	ldr	r2, .L35
	sub	sp, sp, #12
	str	r2, [sp, #4]
	str	r0, [sp]
	mov	r3, #17
	mov	r0, r1
	ldr	r2, .L35+4
	bl	drawDialogue
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	bx	lr
.L36:
	.align	2
.L35:
	.word	openingMap
	.word	.LC1
	.size	clearDialogue, .-clearDialogue
	.align	2
	.global	getCharacterPos
	.syntax unified
	.arm
	.type	getCharacterPos, %function
getCharacterPos:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L47
	sub	r3, r0, #32
	cmp	r3, #58
	bhi	.L37
	ldrb	r3, [r2, r3]
	add	pc, pc, r3, lsl #2
.Lrtx40:
	nop
	.section	.rodata
.L40:
	.byte	(.L45-.Lrtx40-4)/4
	.byte	(.L44-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L46-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L42-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L41-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L37-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.byte	(.L39-.Lrtx40-4)/4
	.text
	.p2align 2
.L46:
	mov	r0, #37
.L37:
	bx	lr
.L39:
	sub	r0, r0, #65
	bx	lr
.L41:
	sub	r0, r0, #22
	bx	lr
.L42:
	mov	r0, #38
	bx	lr
.L45:
	mov	r0, #39
	bx	lr
.L44:
	mov	r0, #36
	bx	lr
.L48:
	.align	2
.L47:
	.word	.L40
	.size	getCharacterPos, .-getCharacterPos
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
