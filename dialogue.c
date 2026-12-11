#include "dialogue.h"

const char* const openingDialogue[OPENING_DIALOGUE_COUNT] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const menu1Dialogue[MENU1_DIALOGUE_COUNT] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const menu2Dialogue[MENU2_DIALOGUE_COUNT] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};
const char* const endingDialogue[ENDING_DIALOGUE_COUNT] = {"HEY", "THIS IS MY GAME", "PLAY IT BRO"};

const int openingDialogueSizes[OPENING_DIALOGUE_COUNT] = {3, 15, 11};
const int menu1DialogueSizes[MENU1_DIALOGUE_COUNT] = {3, 15, 11};
const int menu2DialogueSizes[MENU2_DIALOGUE_COUNT] = {3, 15, 11};
const int endingDialogueSizes[ENDING_DIALOGUE_COUNT] = {3, 15, 11};

const char* const menu1Options[2] = {"SUPERS", "DUPERS"};
const int menu1OptionSizes[2] = {6, 6};
const char* const menu2Options[2] = {"SUPERS", "DUPERS"};
const int menu2OptionSizes[2] = {6, 6};