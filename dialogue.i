# 0 "dialogue.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "dialogue.c"
# 1 "dialogue.h" 1






extern const char* const openingDialogue[3];
extern const int openingDialogueSizes[3];




extern const char* const menu1Dialogue[3];
extern const int menu1DialogueSizes[3];
extern const char* const menu1Options[2];
extern const int menu1OptionSizes[2];




extern const char* const menu2Dialogue[3];
extern const int menu2DialogueSizes[3];
extern const char* const menu2Options[2];
extern const int menu2OptionSizes[2];




extern const char* const endingDialogue[3];
extern const int endingDialogueSizes[3];
# 2 "dialogue.c" 2

const char* const openingDialogue[3] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const menu1Dialogue[3] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const menu2Dialogue[3] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const endingDialogue[3] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};

const int openingDialogueSizes[3] = {3, 15, 11};
const int menu1DialogueSizes[3] = {3, 15, 11};
const int menu2DialogueSizes[3] = {3, 15, 11};
const int endingDialogueSizes[3] = {3, 15, 11};

const char* const menu1Options[2] = {"SUPERS", "DUPERS"};
const int menu1OptionSizes[2] = {6, 6};
const char* const menu2Options[2] = {"SUPERS", "DUPERS"};
const int menu2OptionSizes[2] = {6, 6};
