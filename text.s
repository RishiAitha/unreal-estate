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
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r6, [sp, #40]
	cmp	r6, #0
	ble	.L16
	sub	r10, r2, #1
	mov	r5, r10
	add	r6, r6, r10
	mov	r9, r1
	mov	r8, r0
	mov	r10, r3
	ldr	fp, .L31
	rsb	r7, r2, #1
.L24:
	add	r0, r7, r5
	ldrb	r4, [r5, #1]!	@ zero_extendqisi2
	cmp	r4, #33
	beq	.L26
	sub	r2, r4, #44
	and	r1, r2, #255
	cmp	r1, #46
	bhi	.L19
	ldr	r3, .L31+4
	cmp	r2, #46
	bhi	.L19
	ldrb	r2, [r3, r2]
	add	pc, pc, r2, lsl #2
.Lrtx21:
	nop
	.section	.rodata
.L21:
	.byte	(.L27-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L23-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L22-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L19-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.byte	(.L20-.Lrtx21-4)/4
	.text
	.p2align 2
.L20:
	ldr	r3, .L31+8
	umull	r2, r3, r4, r3
	ldr	r2, .L31+8
	sub	r1, r4, #65
	umull	ip, r2, r1, r2
	lsr	r2, r2, #2
	add	ip, r2, r2, lsl #1
	lsr	r4, r3, #2
	add	r2, r2, ip, lsl #2
	add	r4, r4, #15
	sub	r1, r1, r2
	add	r1, r1, r4, lsl #5
	lsl	r4, r1, #1
.L18:
	mov	r1, r10
	mov	lr, pc
	bx	fp
	ldr	r3, [sp, #44]
	add	r0, r0, r9
	add	r1, r1, r8
	add	r1, r1, r0, lsl #5
	ldrh	r2, [r3, r4]
	lsl	r1, r1, #1
	add	r1, r1, #100663296
	cmp	r5, r6
	strh	r2, [r1]	@ movhi
	bne	.L24
.L16:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L22:
	ldr	r2, .L31+8
	sub	r4, r4, #22
	umull	r1, r2, r4, r2
	lsr	r2, r2, #2
	add	r1, r2, r2, lsl #1
	add	r2, r2, r1, lsl #2
	sub	r4, r4, r2
	add	r4, r4, #704
	lsl	r4, r4, #1
	b	.L18
.L19:
	ldr	r2, .L31+8
	umull	r1, r2, r4, r2
	lsr	r2, r2, #2
	add	r1, r2, r2, lsl #1
	add	r1, r2, r1, lsl #2
	sub	r4, r4, r1
	add	r2, r2, #20
	add	r4, r4, r2, lsl #5
	lsl	r4, r4, #1
	b	.L18
.L26:
	ldr	r4, .L31+12
	b	.L18
.L27:
	ldr	r4, .L31+16
	b	.L18
.L23:
	ldr	r4, .L31+20
	b	.L18
.L32:
	.align	2
.L31:
	.word	__aeabi_idivmod
	.word	.L21
	.word	1321528399
	.word	1428
	.word	1430
	.word	1432
	.size	drawDialogue, .-drawDialogue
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
	cmp	r0, #33
	beq	.L40
	sub	r3, r0, #44
	and	r2, r3, #255
	cmp	r2, #46
	bxhi	lr
	ldr	r2, .L43
	cmp	r3, #46
	bhi	.L33
	ldrb	r3, [r2, r3]
	add	pc, pc, r3, lsl #2
.Lrtx37:
	nop
	.section	.rodata
.L37:
	.byte	(.L41-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L39-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L38-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L33-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.byte	(.L36-.Lrtx37-4)/4
	.text
	.p2align 2
.L41:
	mov	r0, #37
.L33:
	bx	lr
.L36:
	sub	r0, r0, #65
	bx	lr
.L38:
	sub	r0, r0, #22
	bx	lr
.L40:
	mov	r0, #36
	bx	lr
.L39:
	mov	r0, #38
	bx	lr
.L44:
	.align	2
.L43:
	.word	.L37
	.size	getCharacterPos, .-getCharacterPos
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
