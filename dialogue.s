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
	.file	"dialogue.c"
	.text
	.global	endingDialogueSizes
	.global	menu2DialogueSizes
	.global	menu1DialogueSizes
	.global	openingDialogueSizes
	.global	endingDialogue
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"HEY\000"
	.align	2
.LC1:
	.ascii	"THIS IS MY GAME\000"
	.align	2
.LC2:
	.ascii	"PLAY IT BRO\000"
	.global	menu2Dialogue
	.global	menu1Dialogue
	.global	openingDialogue
	.section	.rodata
	.align	2
	.type	endingDialogueSizes, %object
	.size	endingDialogueSizes, 12
endingDialogueSizes:
	.word	3
	.word	15
	.word	11
	.type	menu2DialogueSizes, %object
	.size	menu2DialogueSizes, 12
menu2DialogueSizes:
	.word	3
	.word	15
	.word	11
	.type	menu1DialogueSizes, %object
	.size	menu1DialogueSizes, 12
menu1DialogueSizes:
	.word	3
	.word	15
	.word	11
	.type	openingDialogueSizes, %object
	.size	openingDialogueSizes, 12
openingDialogueSizes:
	.word	3
	.word	15
	.word	11
	.type	endingDialogue, %object
	.size	endingDialogue, 12
endingDialogue:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.type	menu2Dialogue, %object
	.size	menu2Dialogue, 12
menu2Dialogue:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.type	menu1Dialogue, %object
	.size	menu1Dialogue, 12
menu1Dialogue:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.type	openingDialogue, %object
	.size	openingDialogue, 12
openingDialogue:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.ident	"GCC: (devkitARM) 15.2.0"
