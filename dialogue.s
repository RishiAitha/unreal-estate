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
	.global	menu2OptionSizes
	.global	menu2Options
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"SUPERS\000"
	.align	2
.LC1:
	.ascii	"DUPERS\000"
	.global	menu1OptionSizes
	.global	menu1Options
	.global	endingDialogueSizes
	.global	menu2DialogueSizes
	.global	menu1DialogueSizes
	.global	openingDialogueSizes
	.global	endingDialogue
	.align	2
.LC2:
	.ascii	"HEY\000"
	.align	2
.LC3:
	.ascii	"THIS IS MY GAME\000"
	.align	2
.LC4:
	.ascii	"PLAY IT BRO\000"
	.global	menu2Dialogue
	.global	menu1Dialogue
	.global	openingDialogue
	.section	.rodata
	.align	2
	.type	menu2OptionSizes, %object
	.size	menu2OptionSizes, 8
menu2OptionSizes:
	.word	6
	.word	6
	.type	menu2Options, %object
	.size	menu2Options, 8
menu2Options:
	.word	.LC0
	.word	.LC1
	.type	menu1OptionSizes, %object
	.size	menu1OptionSizes, 8
menu1OptionSizes:
	.word	6
	.word	6
	.type	menu1Options, %object
	.size	menu1Options, 8
menu1Options:
	.word	.LC0
	.word	.LC1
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
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.type	menu2Dialogue, %object
	.size	menu2Dialogue, 12
menu2Dialogue:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.type	menu1Dialogue, %object
	.size	menu1Dialogue, 12
menu1Dialogue:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.type	openingDialogue, %object
	.size	openingDialogue, 12
openingDialogue:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.ident	"GCC: (devkitARM) 15.2.0"
