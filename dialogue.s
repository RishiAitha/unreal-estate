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
	.ascii	"FAMOUS\000"
	.align	2
.LC1:
	.ascii	"SHIELD\000"
	.global	menu1OptionSizes
	.global	menu1Options
	.align	2
.LC2:
	.ascii	"BOOST!\000"
	.align	2
.LC3:
	.ascii	"RISKY!\000"
	.global	endingDialogueSizes
	.global	menu2DialogueSizes
	.global	menu1DialogueSizes
	.global	openingDialogueSizes
	.global	endingDialogue
	.align	2
.LC4:
	.ascii	"WHAT AMAZING     WORK!\000"
	.align	2
.LC5:
	.ascii	"YOUVE BECOME THE BEST AGENT IN THESOLAR SYSTEM!\000"
	.align	2
.LC6:
	.ascii	"EACH HOME YOU    HELPED FIND...   THATS ANOTHER    "
	.ascii	"FAMILY WITH A    BETTER LIFE!\000"
	.align	2
.LC7:
	.ascii	"THATS ALL THANKS TO YOU.\000"
	.align	2
.LC8:
	.ascii	"AND I MADE TOOONSOF CASH!!!!!!!\000"
	.align	2
.LC9:
	.ascii	"GOODBYE!         COME AGAIN SOON  AND TRY AND DO   "
	.ascii	"EVEN BETTER!\000"
	.global	menu2Dialogue
	.align	2
.LC10:
	.ascii	"HEY THERE! YOUVE REALLY GOTTEN THEHANG OF THIS.    "
	.ascii	"YOULL BE MOVING  TO THE TOP OF THELADDER IN NO     "
	.ascii	"TIME!\000"
	.align	2
.LC11:
	.ascii	"IN FACT, LETS    GIVE YOU A TASTE.IM SENDING YOU TO"
	.ascii	"JUPITER, THE     BUSIEST MARKET INTHE SYSTEM.\000"
	.align	2
.LC12:
	.ascii	"IF YOU CAN HELP  YOUR CLIENTS     THERE, ILL BE    "
	.ascii	"REALLY IMPRESSED.\000"
	.align	2
.LC13:
	.ascii	"I WONT LEAVE YOU HANGING THOUGH.  TAKE ONE OF      "
	.ascii	"THESE.\000"
	.align	2
.LC14:
	.ascii	"FAMOUS...        POPULARITY       INCREASES FASTER."
	.ascii	"                 SHIELD...        IMMUNE TO DAMAGE "
	.ascii	"FROM HAYMOS.\000"
	.global	menu1Dialogue
	.align	2
.LC15:
	.ascii	"GREAT WORK! THAT WAS QUITE THE    PERFORMANCE. I   "
	.ascii	"LOVE SELLING     MORTAGES TO      EVERYONE.\000"
	.align	2
.LC16:
	.ascii	"ONES THEY CAN    TOTALLY AFFORD. IHOPE.\000"
	.align	2
.LC17:
	.ascii	"ANYWAY. THATS    BESIDES THE      POINT. OUT OF    "
	.ascii	"YOUR CONTROL.    LETS GET BACK TO BUSINESS.\000"
	.align	2
.LC18:
	.ascii	"HOW CAN WE HELP  YOUR CLIENTS     FASTER...\000"
	.align	2
.LC19:
	.ascii	"I KNOW! PICK ONE OF THESE.\000"
	.align	2
.LC20:
	.ascii	"BOOST ...        INCREASES SCORE  RATE.            "
	.ascii	"                 RISKY ...        INCREASES        "
	.ascii	"POPULARITY GAINS AND LOSSES.\000"
	.global	openingDialogue
	.align	2
.LC21:
	.ascii	"HELLO! WELCOME TOYOUR NEW REALTOR JOB!\000"
	.align	2
.LC22:
	.ascii	"THE MARKET IS    BOOOOOOOOMING    RIGHT NOW!\000"
	.align	2
.LC23:
	.ascii	"I NEED YOU TO GETOUT THERE AND    SELL SOME HOMES!\000"
	.align	2
.LC24:
	.ascii	"YOULL GO TO THE  MOON FIRST. FIND THE HOUSES PEOPLE"
	.ascii	"PREFER, AND FAST!DO WELL AND YOULLBECOME VERY      "
	.ascii	"POPULAR. AND ILL MAKE MONEY!\000"
	.align	2
.LC25:
	.ascii	"GET THINGS WRONG OR BUMP INTO     THOSE PESKY      "
	.ascii	"HAYMOS, AND      PEOPLE WONT LIKE YOU AS MUCH.\000"
	.align	2
.LC26:
	.ascii	"MAKE SURE YOU    SHOW YOUR CLIENTSIN PROPERLY.     "
	.ascii	"DRIVE RIGHT BELOWA HOUSE TO SELECTIT.\000"
	.align	2
.LC27:
	.ascii	"GOOD LUCK!\000"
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
	.word	.LC2
	.word	.LC3
	.type	endingDialogueSizes, %object
	.size	endingDialogueSizes, 24
endingDialogueSizes:
	.word	22
	.word	47
	.word	80
	.word	24
	.word	31
	.word	63
	.type	menu2DialogueSizes, %object
	.size	menu2DialogueSizes, 20
menu2DialogueSizes:
	.word	107
	.word	96
	.word	68
	.word	57
	.word	114
	.type	menu1DialogueSizes, %object
	.size	menu1DialogueSizes, 24
menu1DialogueSizes:
	.word	94
	.word	39
	.word	94
	.word	43
	.word	26
	.word	130
	.type	openingDialogueSizes, %object
	.size	openingDialogueSizes, 28
openingDialogueSizes:
	.word	38
	.word	44
	.word	50
	.word	130
	.word	97
	.word	88
	.word	10
	.type	endingDialogue, %object
	.size	endingDialogue, 24
endingDialogue:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.type	menu2Dialogue, %object
	.size	menu2Dialogue, 20
menu2Dialogue:
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.type	menu1Dialogue, %object
	.size	menu1Dialogue, 24
menu1Dialogue:
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.type	openingDialogue, %object
	.size	openingDialogue, 28
openingDialogue:
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.ident	"GCC: (devkitARM) 15.2.0"
