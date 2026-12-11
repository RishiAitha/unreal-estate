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
	and	lr, r9, #255
	lsl	r5, r5, #16
	ldr	r7, .L14+12
	ldr	r6, .L14+16
	orr	lr, lr, #4096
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
	cmp	r5, r0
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
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #12
	mov	r6, r0
	ldr	r0, [sp, #56]
	cmn	r0, #1
	mov	r7, r1
	beq	.L42
	mov	r1, r3
	ldr	r3, .L43
	ldrb	r4, [r2, r0]	@ zero_extendqisi2
	mov	lr, pc
	bx	r3
	ldr	lr, .L43+4
	sub	ip, r4, #32
	add	r0, r0, r7
	add	r3, r1, r6
	cmp	ip, #58
	bhi	.L30
	ldrb	ip, [lr, ip]
	add	pc, pc, ip, lsl #2
.Lrtx32:
	nop
	.section	.rodata
.L32:
	.byte	(.L39-.Lrtx32-4)/4
	.byte	(.L36-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L35-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L34-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L33-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L30-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.byte	(.L31-.Lrtx32-4)/4
	.text
	.p2align 2
.L42:
	ldr	r1, [sp, #48]
	cmp	r1, #0
	ble	.L16
	sub	r5, r1, #1
	ldr	r9, .L43
	ldr	r8, .L43+8
	str	r3, [sp, #4]
	add	r5, r2, r5
	rsb	r4, r2, #1
	sub	fp, r2, #1
.L28:
	add	r0, r4, fp
	ldr	r1, [sp, #4]
	mov	lr, pc
	bx	r9
	ldrb	r10, [fp, #1]!	@ zero_extendqisi2
	sub	ip, r10, #32
	add	r0, r0, r7
	add	r1, r1, r6
	cmp	ip, #58
	bhi	.L20
	ldrb	ip, [r8, ip]
	add	pc, pc, ip, lsl #2
.Lrtx22:
	nop
	.section	.rodata
.L22:
	.byte	(.L27-.Lrtx22-4)/4
	.byte	(.L38-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L25-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L24-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L23-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L20-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.byte	(.L21-.Lrtx22-4)/4
	.text
	.p2align 2
.L21:
	ldr	r3, .L43+12
	umull	lr, r3, r10, r3
	lsr	r3, r3, #2
	add	r2, r3, #15
	ldr	r3, .L43+12
	sub	ip, r10, #65
	umull	lr, r3, ip, r3
	lsr	r3, r3, #2
	add	lr, r3, r3, lsl #1
	add	r3, r3, lr, lsl #2
	sub	ip, ip, r3
	add	ip, ip, r2, lsl #5
	lsl	r3, ip, #1
.L26:
	ldr	r2, [sp, #52]
	add	r1, r1, r0, lsl #5
	ldrh	r3, [r2, r3]
	lsl	r1, r1, #1
	add	r1, r1, #100663296
	cmp	fp, r5
	strh	r3, [r1]	@ movhi
	bne	.L28
.L16:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L23:
	ldr	ip, .L43+12
	sub	r3, r10, #22
	umull	lr, ip, r3, ip
	lsr	ip, ip, #2
	add	lr, ip, ip, lsl #1
	add	ip, ip, lr, lsl #2
	sub	r3, r3, ip
	add	r3, r3, #704
	lsl	r3, r3, #1
	b	.L26
.L20:
	ldr	ip, .L43+12
	umull	lr, ip, r10, ip
	lsr	ip, ip, #2
	add	lr, ip, ip, lsl #1
	add	lr, ip, lr, lsl #2
	sub	r3, r10, lr
	add	ip, ip, #20
	add	r3, r3, ip, lsl #5
	lsl	r3, r3, #1
	b	.L26
.L24:
	ldr	r3, .L43+16
	b	.L26
.L25:
	ldr	r3, .L43+20
	b	.L26
.L31:
	ldr	r1, .L43+12
	sub	ip, r4, #65
	umull	lr, r2, r1, r4
	umull	lr, r1, ip, r1
	lsr	r1, r1, #2
	add	lr, r1, r1, lsl #1
	lsr	r2, r2, #2
	add	r1, r1, lr, lsl #2
	add	r2, r2, #15
	sub	ip, ip, r1
	add	ip, ip, r2, lsl #5
	lsl	r2, ip, #1
.L37:
	ldr	r1, [sp, #52]
	add	r3, r3, r0, lsl #5
	ldrh	r2, [r1, r2]
	lsl	r3, r3, #1
	add	r3, r3, #100663296
	strh	r2, [r3]	@ movhi
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L33:
	ldr	r1, .L43+12
	sub	r2, r4, #22
	umull	ip, r1, r2, r1
	lsr	r1, r1, #2
	add	ip, r1, r1, lsl #1
	add	r1, r1, ip, lsl #2
	sub	r2, r2, r1
	add	r2, r2, #704
	lsl	r2, r2, #1
	b	.L37
.L30:
	ldr	r1, .L43+12
	umull	r2, r1, r4, r1
	lsr	r1, r1, #2
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	sub	r2, r4, r2
	add	r1, r1, #20
	add	r2, r2, r1, lsl #5
	lsl	r2, r2, #1
	b	.L37
.L38:
	ldr	r3, .L43+24
	b	.L26
.L36:
	ldr	r2, .L43+24
	b	.L37
.L35:
	ldr	r2, .L43+20
	b	.L37
.L27:
	mov	r3, #1216
	b	.L26
.L39:
	mov	r2, #1216
	b	.L37
.L34:
	ldr	r2, .L43+16
	b	.L37
.L44:
	.align	2
.L43:
	.word	__aeabi_idivmod
	.word	.L32
	.word	.L22
	.word	1321528399
	.word	1432
	.word	1430
	.word	1428
	.size	drawDialogue, .-drawDialogue
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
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
	ldr	ip, .L58
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, .L58+4
	ldr	r5, .L58+8
	ldr	r4, .L58+12
	ldr	r7, .L58+16
	sub	r0, ip, #1
	add	lr, ip, #186
	rsb	ip, ip, #1
.L54:
	add	r3, ip, r0
	umull	r1, r2, r4, r3
	ldrb	r1, [r0, #1]!	@ zero_extendqisi2
	bic	r9, r2, #15
	add	r9, r9, r2, lsr #4
	sub	r3, r3, r9
	lsr	r2, r2, #4
	sub	r8, r1, #32
	add	r3, r3, #2
	add	r2, r2, #2
	cmp	r8, #58
	bhi	.L46
	ldrb	r8, [r6, r8]
	add	pc, pc, r8, lsl #2
.Lrtx48:
	nop
	.section	.rodata
.L48:
	.byte	(.L53-.Lrtx48-4)/4
	.byte	(.L55-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L51-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L50-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L49-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L46-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.byte	(.L47-.Lrtx48-4)/4
	.text
	.p2align 2
.L47:
	sub	r9, r1, #65
	umull	r8, r1, r7, r1
	umull	r10, r8, r7, r9
	lsr	r8, r8, #2
	add	r10, r8, r8, lsl #1
	lsr	r1, r1, #2
	add	r8, r8, r10, lsl #2
	add	r1, r1, #15
	sub	r9, r9, r8
	add	r9, r9, r1, lsl #5
	lsl	r1, r9, #1
.L52:
	add	r3, r3, r2, lsl #5
	lsl	r3, r3, #1
	ldrh	r2, [r5, r1]
	add	r3, r3, #100663296
	cmp	r0, lr
	strh	r2, [r3]	@ movhi
	bne	.L54
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L49:
	sub	r1, r1, #22
	umull	r9, r8, r7, r1
	lsr	r8, r8, #2
	add	r9, r8, r8, lsl #1
	add	r8, r8, r9, lsl #2
	sub	r1, r1, r8
	add	r1, r1, #704
	lsl	r1, r1, #1
	b	.L52
.L46:
	umull	r9, r8, r7, r1
	lsr	r8, r8, #2
	add	r9, r8, r8, lsl #1
	add	r9, r8, r9, lsl #2
	sub	r1, r1, r9
	add	r8, r8, #20
	add	r1, r1, r8, lsl #5
	lsl	r1, r1, #1
	b	.L52
.L51:
	ldr	r1, .L58+20
	b	.L52
.L50:
	ldr	r1, .L58+24
	b	.L52
.L55:
	ldr	r1, .L58+28
	b	.L52
.L53:
	mov	r1, #1216
	b	.L52
.L59:
	.align	2
.L58:
	.word	.LC2
	.word	.L48
	.word	menuMap
	.word	-252645135
	.word	1321528399
	.word	1430
	.word	1432
	.word	1428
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
	ldr	r2, .L70
	sub	r3, r0, #32
	cmp	r3, #58
	bhi	.L60
	ldrb	r3, [r2, r3]
	add	pc, pc, r3, lsl #2
.Lrtx63:
	nop
	.section	.rodata
.L63:
	.byte	(.L68-.Lrtx63-4)/4
	.byte	(.L67-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L69-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L65-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L64-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L60-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.byte	(.L62-.Lrtx63-4)/4
	.text
	.p2align 2
.L69:
	mov	r0, #37
.L60:
	bx	lr
.L62:
	sub	r0, r0, #65
	bx	lr
.L64:
	sub	r0, r0, #22
	bx	lr
.L65:
	mov	r0, #38
	bx	lr
.L68:
	mov	r0, #39
	bx	lr
.L67:
	mov	r0, #36
	bx	lr
.L71:
	.align	2
.L70:
	.word	.L63
	.size	getCharacterPos, .-getCharacterPos
	.global	__aeabi_idivmod
	.ident	"GCC: (devkitARM) 15.2.0"
