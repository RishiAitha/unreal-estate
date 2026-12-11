# 0 "dialogue.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "dialogue.c"
# 1 "dialogue.h" 1






extern const char* const openingDialogue[7];
extern const int openingDialogueSizes[7];




extern const char* const menu1Dialogue[6];
extern const int menu1DialogueSizes[6];
extern const char* const menu1Options[2];
extern const int menu1OptionSizes[2];




extern const char* const menu2Dialogue[5];
extern const int menu2DialogueSizes[5];
extern const char* const menu2Options[2];
extern const int menu2OptionSizes[2];




extern const char* const endingDialogue[6];
extern const int endingDialogueSizes[6];
# 2 "dialogue.c" 2

const char* const openingDialogue[7] = {
    "HELLO! WELCOME TOYOUR NEW REALTOR JOB!",
    "THE MARKET IS    BOOOOOOOOMING    RIGHT NOW!",
    "I NEED YOU TO GETOUT THERE AND    SELL SOME HOMES!",
    "YOULL GO TO THE  MOON FIRST. FIND THE HOUSES PEOPLEPREFER, AND FAST!DO WELL AND YOULLBECOME VERY      POPULAR. AND ILL MAKE MONEY!",
    "GET THINGS WRONG OR BUMP INTO     THOSE PESKY      HAYMOS, AND      PEOPLE WONT LIKE YOU AS MUCH.",
    "MAKE SURE YOU    SHOW YOUR CLIENTSIN PROPERLY.     DRIVE RIGHT BELOWA HOUSE TO SELECTIT.",
    "GOOD LUCK!"
};
const char* const menu1Dialogue[6] = {
    "GREAT WORK! THAT WAS QUITE THE    PERFORMANCE. I   LOVE SELLING     MORTAGES TO      EVERYONE.",
    "ONES THEY CAN    TOTALLY AFFORD. IHOPE.",
    "ANYWAY. THATS    BESIDES THE      POINT. OUT OF    YOUR CONTROL.    LETS GET BACK TO BUSINESS.",
    "HOW CAN WE HELP  YOUR CLIENTS     FASTER...",
    "I KNOW! PICK ONE OF THESE.",
    "BOOST ...        INCREASES SCORE  RATE.                             RISKY ...        INCREASES        POPULARITY GAINS AND LOSSES."
};
const char* const menu2Dialogue[5] = {
    "HEY THERE! YOUVE REALLY GOTTEN THEHANG OF THIS.    YOULL BE MOVING  TO THE TOP OF THELADDER IN NO     TIME!",
    "IN FACT, LETS    GIVE YOU A TASTE.IM SENDING YOU TOJUPITER, THE     BUSIEST MARKET INTHE SYSTEM.",
    "IF YOU CAN HELP  YOUR CLIENTS     THERE, ILL BE    REALLY IMPRESSED.",
    "I WONT LEAVE YOU HANGING THOUGH.  TAKE ONE OF      THESE.",
    "FAMOUS...        POPULARITY       INCREASES FASTER.                 SHIELD...        IMMUNE TO DAMAGE FROM HAYMOS."};
const char* const endingDialogue[6] = {
    "WHAT AMAZING     WORK!",
    "YOUVE BECOME THE BEST AGENT IN THESOLAR SYSTEM!",
    "EACH HOME YOU    HELPED FIND...   THATS ANOTHER    FAMILY WITH A    BETTER LIFE!",
    "THATS ALL THANKS TO YOU.",
    "AND I MADE TOOONSOF CASH!!!!!!!",
    "GOODBYE!         COME AGAIN SOON  AND TRY AND DO   EVEN BETTER!"
};

const int openingDialogueSizes[7] = {38, 44, 50, 130, 97, 88, 10};
const int menu1DialogueSizes[6] = {94, 39, 94, 43, 26, 130};
const int menu2DialogueSizes[5] = {107, 96, 68, 57, 114};
const int endingDialogueSizes[6] = {22, 47, 80, 24, 31, 63};

const char* const menu1Options[2] = {"BOOST!", "RISKY!"};
const int menu1OptionSizes[2] = {6, 6};
const char* const menu2Options[2] = {"FAMOUS", "SHIELD"};
const int menu2OptionSizes[2] = {6, 6};
