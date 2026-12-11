# 0 "state.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "state.c"
# 1 "state.h" 1







typedef void (*void_fn_t)(void);

enum states {START, INSTRUCTIONS, GAME, PAUSE, MENU, WIN};
typedef enum {OPENING, LEVEL1, MENU1, LEVEL2, MENU2, LEVEL3, ENDING} Progress;

typedef struct {
    int state;
    unsigned char initialized;
    void_fn_t initState;
    void_fn_t doState;
} State;

void initStart(void);
void doStart(void);
void initInstructions(void);
void doInstructions(void);
void initGame(void);
void doGame(void);
void initPause(void);
void doPause(void);
void initMenu(void);
void doMenu(void);
void initWin(void);
void doWin(void);
void driveStates(void);

void setupInterrupts(void);
void interruptHandler(void);
void playMusic(void);
void playSFX(int type);

extern State game_states[6];
extern State current_state;




extern int timer;
extern int score;
extern int multiplier;
extern int displayMult;
extern int highScore;

extern int playerDelay;
extern int timerDelay;
extern int scoreDelay;
extern int immunityDelay;
extern int bgShiftDelay;
extern int bg2ShiftDelay;
extern int bg1hOff;
extern int bg2hOff;
extern int immunityActive;
extern int immunityColor;
extern int textDelay;

extern int dialogueNum;

extern int cheatActive;


extern int musicStartTime;
extern int songTimerInterval;
extern int currentMusicLength;
extern const signed char* currentSongData;
extern int vBlankCount;
extern int sfxStartTime;
extern int sfxTimerInterval;
extern int currentSfxLength;
extern const signed char* currentSfxData;


extern int scoreBoost;
extern int jeapordy;
extern int multBoost;
extern int shield;
# 2 "state.c" 2
# 1 "mode0.h" 1



# 1 "gba.h" 1




typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;
typedef signed long long s64;
typedef unsigned long long u64;
typedef void (*ihp)(void);






extern volatile unsigned short *videoBuffer;
# 44 "gba.h"
int collision(int x1, int y1, int width1, int height1, int x2, int y2, int width2, int height2);


void waitForVBlank();
# 63 "gba.h"
extern unsigned short oldButtons;
extern unsigned short buttons;




typedef volatile struct {
    volatile void* src;
    volatile void* dest;
    unsigned int ctrl;
} DMAChannel;
# 97 "gba.h"
void DMANow(int channel, volatile void *src, volatile void *dest, unsigned int ctrl);
# 5 "mode0.h" 2
# 32 "mode0.h"
typedef struct {
 u16 tileimg[8192];
} CB;



typedef struct {
 u16 tilemap[1024];
} SB;
# 50 "mode0.h"
u8 colorAt(int, int, void*, int);

extern int hOff;
extern int vOff;
# 3 "state.c" 2
# 1 "sprites.h" 1
# 10 "sprites.h"
typedef struct {
  u16 attr0;
  u16 attr1;
  u16 attr2;
  u16 fill;
} OBJ_ATTR;



extern OBJ_ATTR shadowOAM[128];
# 64 "sprites.h"
void hideSprites();


typedef enum {NONE, LEFT, RIGHT, UP, DOWN} Direction;


typedef struct {
  int x;
  int y;
  int xVel;
  int yVel;
  int width;
  int height;
  int timeUntilNextFrame;
  Direction direction;
  int isAnimating;
  int currentFrame;
  int numFrames;
  u8 oamIndex;
} Sprite;

typedef struct {
  Sprite components[4];
  int choices[4];
} House;
# 100 "sprites.h"
extern Sprite player;
extern House houses[25];
extern Sprite sidebarPanels[3];
extern Sprite timerDisplay[3];
extern Sprite multDisplay[3];
extern Sprite menuButton;
extern Sprite enemies[4];
# 4 "state.c" 2
# 1 "text.h" 1



void drawNumberSprites(int x, int y, int num, int oamIndex, int space);
void drawDialogue(int x, int y, char* c, int width, int size, const unsigned short* map, int index);
void clearDialogue();

int getCharacterPos(char c);
# 5 "state.c" 2
# 1 "print.h" 1
# 25 "print.h"
# 1 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 1 3 4
# 9 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 3 4
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 1 3 4
# 12 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 1 3 4







# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 1 3 4
# 28 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/_newlib_version.h" 1 3 4
# 29 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 2 3 4
# 9 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 2 3 4
# 41 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int8_t;

typedef unsigned char __uint8_t;
# 55 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int16_t;

typedef short unsigned int __uint16_t;
# 77 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int32_t;

typedef long unsigned int __uint32_t;
# 103 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int64_t;

typedef long long unsigned int __uint64_t;
# 134 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int_least8_t;

typedef unsigned char __uint_least8_t;
# 160 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int_least16_t;

typedef short unsigned int __uint_least16_t;
# 182 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int_least32_t;

typedef long unsigned int __uint_least32_t;
# 200 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int_least64_t;

typedef long long unsigned int __uint_least64_t;
# 214 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __intmax_t;







typedef long long unsigned int __uintmax_t;







typedef int __intptr_t;

typedef unsigned int __uintptr_t;
# 13 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 1 3 4
# 35 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 190 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 14 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 1 3 4
# 20 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 3 4
typedef __int8_t int8_t ;



typedef __uint8_t uint8_t ;







typedef __int16_t int16_t ;



typedef __uint16_t uint16_t ;







typedef __int32_t int32_t ;



typedef __uint32_t uint32_t ;







typedef __int64_t int64_t ;



typedef __uint64_t uint64_t ;






typedef __intmax_t intmax_t;




typedef __uintmax_t uintmax_t;




typedef __intptr_t intptr_t;




typedef __uintptr_t uintptr_t;
# 15 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4






typedef __int_least8_t int_least8_t;
typedef __uint_least8_t uint_least8_t;




typedef __int_least16_t int_least16_t;
typedef __uint_least16_t uint_least16_t;




typedef __int_least32_t int_least32_t;
typedef __uint_least32_t uint_least32_t;




typedef __int_least64_t int_least64_t;
typedef __uint_least64_t uint_least64_t;
# 51 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast8_t;
  typedef unsigned int uint_fast8_t;
# 61 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast16_t;
  typedef unsigned int uint_fast16_t;
# 71 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast32_t;
  typedef unsigned int uint_fast32_t;
# 81 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef long long int int_fast64_t;
  typedef long long unsigned int uint_fast64_t;
# 12 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 2 3 4
#pragma GCC diagnostic pop
# 26 "print.h" 2
# 35 "print.h"

# 35 "print.h"
uint8_t mgba_open(void);
void mgba_printf_level(int level, const char* ptr, ...);
void mgba_printf(const char* string, ...);
void mgba_break(void);
void mgba_close(void);
# 6 "state.c" 2

# 1 "startBG.h" 1
# 22 "startBG.h"
extern const unsigned short startBGTiles[5632];


extern const unsigned short startBGMap[1024];


extern const unsigned short startBGPal[256];
# 8 "state.c" 2
# 1 "startBG1.h" 1
# 22 "startBG1.h"
extern const unsigned short startBG1Tiles[848];


extern const unsigned short startBG1Map[1024];


extern const unsigned short startBG1Pal[256];
# 9 "state.c" 2
# 1 "startBG2.h" 1
# 22 "startBG2.h"
extern const unsigned short startBG2Tiles[272];


extern const unsigned short startBG2Map[1024];


extern const unsigned short startBG2Pal[256];
# 10 "state.c" 2
# 1 "instructionsBG.h" 1
# 22 "instructionsBG.h"
extern const unsigned short instructionsBGTiles[5840];


extern const unsigned short instructionsBGMap[1024];


extern const unsigned short instructionsBGPal[256];
# 11 "state.c" 2
# 1 "winBG.h" 1
# 22 "winBG.h"
extern const unsigned short winBGTiles[6144];


extern const unsigned short winBGMap[1024];


extern const unsigned short winBGPal[256];
# 12 "state.c" 2
# 1 "pause.h" 1
# 22 "pause.h"
extern const unsigned short pauseTiles[4896];


extern const unsigned short pauseMap[1024];


extern const unsigned short pausePal[256];
# 13 "state.c" 2
# 1 "level1BG.h" 1
# 22 "level1BG.h"
extern const unsigned short level1BGTiles[400];


extern const unsigned short level1BGMap[4096];


extern const unsigned short level1BGPal[256];
# 14 "state.c" 2
# 1 "level2BG.h" 1
# 22 "level2BG.h"
extern const unsigned short level2BGTiles[400];


extern const unsigned short level2BGMap[4096];


extern const unsigned short level2BGPal[256];
# 15 "state.c" 2
# 1 "level3BG.h" 1
# 22 "level3BG.h"
extern const unsigned short level3BGTiles[656];


extern const unsigned short level3BGMap[4096];


extern const unsigned short level3BGPal[256];
# 16 "state.c" 2
# 1 "cheatBG.h" 1
# 22 "cheatBG.h"
extern const unsigned short cheatBGTiles[144];


extern const unsigned short cheatBGMap[4096];


extern const unsigned short cheatBGPal[256];
# 17 "state.c" 2
# 1 "gameCollisionMap.h" 1
# 21 "gameCollisionMap.h"
extern const unsigned short gameCollisionMapBitmap[131072];


extern const unsigned short gameCollisionMapPal[256];
# 18 "state.c" 2

# 1 "menu.h" 1
# 22 "menu.h"
extern const unsigned short menuTiles[1552];


extern const unsigned short menuMap[1024];


extern const unsigned short menuPal[256];
# 20 "state.c" 2

# 1 "spritesheet.h" 1
# 21 "spritesheet.h"
extern const unsigned short spritesheetTiles[16384];


extern const unsigned short spritesheetPal[256];
# 22 "state.c" 2
# 1 "spritesheet1.h" 1
# 21 "spritesheet1.h"
extern const unsigned short spritesheet1Tiles[16384];


extern const unsigned short spritesheet1Pal[256];
# 23 "state.c" 2
# 1 "spritesheet2.h" 1
# 21 "spritesheet2.h"
extern const unsigned short spritesheet2Tiles[16384];


extern const unsigned short spritesheet2Pal[256];
# 24 "state.c" 2
# 1 "menuSpritesheet.h" 1
# 21 "menuSpritesheet.h"
extern const unsigned short menuSpritesheetTiles[16384];


extern const unsigned short menuSpritesheetPal[256];
# 25 "state.c" 2

# 1 "player.h" 1
# 15 "player.h"
void initializePlayer(void);
void updatePlayer(int);
void drawPlayer(void);
# 27 "state.c" 2
# 1 "houses.h" 1
# 11 "houses.h"
extern int correctHouse;

void initializeHouses(void);

void drawHouses(int palRow);

void chooseCorrectHouse(void);
void drawCorrectHouse(int palRow);
# 28 "state.c" 2
# 1 "ui.h" 1







void initializeUI(void);
void updateUI(void);
void drawUI(void);
void drawGuessFeedback(int type);
void drawButton(int x, int y);
# 29 "state.c" 2
# 1 "enemy.h" 1





void initializeEnemies(int count);
void updateEnemies(int count);
void drawEnemies(int count);
# 30 "state.c" 2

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
# 32 "state.c" 2

# 1 "menuSong.h" 1


extern const unsigned int menuSong_sampleRate;
extern const unsigned int menuSong_length;
extern const signed char menuSong_data[];
# 34 "state.c" 2
# 1 "level1Song.h" 1


extern const unsigned int level1Song_sampleRate;
extern const unsigned int level1Song_length;
extern const signed char level1Song_data[];
# 35 "state.c" 2
# 1 "level2Song.h" 1


extern const unsigned int level2Song_sampleRate;
extern const unsigned int level2Song_length;
extern const signed char level2Song_data[];
# 36 "state.c" 2
# 1 "level3Song.h" 1


extern const unsigned int level3Song_sampleRate;
extern const unsigned int level3Song_length;
extern const signed char level3Song_data[];
# 37 "state.c" 2
# 1 "correctEffect.h" 1


extern const unsigned int correctEffect_sampleRate;
extern const unsigned int correctEffect_length;
extern const signed char correctEffect_data[];
# 38 "state.c" 2
# 1 "wrongEffect.h" 1


extern const unsigned int wrongEffect_sampleRate;
extern const unsigned int wrongEffect_length;
extern const signed char wrongEffect_data[];
# 39 "state.c" 2
# 1 "sound.h" 1
# 40 "state.c" 2




State game_states[] = {
    {START, 0, initStart, doStart},
    {INSTRUCTIONS, 0, initInstructions, doInstructions},
    {GAME, 0, initGame, doGame},
    {PAUSE, 0, initPause, doPause},
    {MENU, 0, initMenu, doMenu},
    {WIN, 0, initWin, doWin},
};

State current_state = {START, 0, initStart, doStart};

Progress current_progress = OPENING;


int fromPause = 0;


int score = 0;
int highScore = 0;
int multiplier = 0;
int displayMult = 0;
int timer;
int immunityActive = 0;
int immunityColor;
int originalColors[3];
int cheatActive = 0;


int playerDelay = 0;
int timerDelay = 0;
int scoreDelay = 0;
int immunityDelay = 0;
int bgShiftDelay = 0;
int bg2ShiftDelay = 0;
int bg1hOff = 0;
int bg2hOff = 0;
int textDelay = 0;


int dialogueCount = 0;
int dialogueMax = 0;
int buttonActive = 0;
int buttonPos = 0;
int charIndex = 0;
int showingDialogue = 0;
const char* const* currentDialogueList;
const int* currentDialogueSizes;
const char* const* currentButtonOptions;
const int* currentOptionSizes;


int scoreBoost = 0;
int jeapordy = 0;
int multBoost = 0;
int shield = 0;

int musicStartTime = 0;
int songTimerInterval = 0;
int vBlankCount = 0;
int currentMusicLength = 0;
const signed char* currentSongData;

int sfxStartTime = 0;
int sfxTimerInterval = 0;
int currentSfxLength = 0;
const signed char* currentSfxData;

void playSFX(int type) {
    int oldIme = *(unsigned short*)0x4000208;
    *(unsigned short*)0x4000208 = 0;
    *(volatile unsigned short*)0x4000106 = 0;
    ((DMAChannel*)0x040000B0)[2].ctrl = 0;
    (*(volatile u16*)0x04000082) |= 0x8000;

    if (type == 0) {
        currentSfxLength = (59.727) * correctEffect_length / correctEffect_sampleRate;
        sfxTimerInterval = ((1 << 16) - ((16777216) / (correctEffect_sampleRate)));
        currentSfxData = correctEffect_data;
    } else {
        currentSfxLength = (59.727) * wrongEffect_length / wrongEffect_sampleRate;
        sfxTimerInterval = ((1 << 16) - ((16777216) / (wrongEffect_sampleRate)));
        currentSfxData = wrongEffect_data;
    }

    *(volatile unsigned short*)0x4000104 = sfxTimerInterval;
    *(volatile unsigned short*)0x4000106 = (1<<7);

    DMANow(2, currentSfxData, (volatile unsigned int*)0x040000A4, (3 << 28) | (2 << 21) | (1 << 26) | (1 << 25));

    sfxStartTime = vBlankCount;
    *(unsigned short*)0x4000208 = oldIme;
}

void playMusic(void) {
    int oldIme = *(unsigned short*)0x4000208;
    *(unsigned short*)0x4000208 = 0;
    *(volatile unsigned short*)0x4000102 = 0;

    if (current_state.state != GAME) {
        currentMusicLength = (59.727) * menuSong_length / menuSong_sampleRate;
        songTimerInterval = ((1 << 16) - ((16777216) / (menuSong_sampleRate)));
        currentSongData = menuSong_data;
    } else if (current_progress == LEVEL1) {
        currentMusicLength = (59.727) * level1Song_length / level1Song_sampleRate;
        songTimerInterval = ((1 << 16) - ((16777216) / (level1Song_sampleRate)));
        currentSongData = level1Song_data;
    } else if (current_progress == LEVEL2) {
        currentMusicLength = (59.727) * level2Song_length / level2Song_sampleRate;
        songTimerInterval = ((1 << 16) - ((16777216) / (level2Song_sampleRate)));
        currentSongData = level2Song_data;
    } else {
        currentMusicLength = (59.727) * level3Song_length / level3Song_sampleRate;
        songTimerInterval = ((1 << 16) - ((16777216) / (level3Song_sampleRate)));
        currentSongData = level3Song_data;
    }

    *(volatile unsigned short*)0x4000100 = songTimerInterval;
    *(volatile unsigned short*)0x4000102 = (1<<7);

    DMANow(1, currentSongData, (volatile unsigned int*)0x040000A0, (3 << 28) | (2 << 21) | (1 << 26) | (1 << 25));

    musicStartTime = vBlankCount;
    *(unsigned short*)0x4000208 = oldIme;
}

void interruptHandler(void) {
    *(unsigned short*)0x4000208 = 0;
    if (*(volatile unsigned short*)0x4000202 & 1 << 0) {
        vBlankCount++;
        if ((vBlankCount - musicStartTime) >= currentMusicLength) {
            playMusic();
        }
        if (currentSfxLength > 0 && (vBlankCount - sfxStartTime) >= currentSfxLength) {
            *(volatile unsigned short*)0x4000106 = 0;
            ((DMAChannel*)0x040000B0)[2].ctrl = 0;
            (*(volatile u16*)0x04000082) |= 0x8000;
            currentSfxLength = 0;
        }
    }

    *(volatile unsigned short*)0x4000202 = *(volatile unsigned short*)0x4000202;
    *(unsigned short*)0x4000208 = 1;
}

void setupInterrupts(void) {
    *(unsigned short*)0x4000208 = 0;
    *((ihp*)0x03007FFC) = interruptHandler;
    *(unsigned short*)0x4000200 |= 1 << 0;
    *(unsigned short*)0x4000004 |= (1 << 3);
    *(unsigned short*)0x4000208 = 1;
}

void driveStates(void) {
    if (!current_state.initialized && current_state.initState) {
        current_state.initState();
        current_state.initialized = 1;
    }
    current_state.doState();
}

void initStart(void) {
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << (8 + (1 % 4))) | (1 << (8 + (2 % 4))) | (1 << 12);

    (*(volatile u16*)0x04000080) = 0;
    (*(volatile u16*)0x04000084) = 0x0080;
    (*(volatile u16*)0x04000082) = 0x0002 | 0x0004 | 0x0000 | 0x0300 | 0x3000 | 0x0000 | 0x4000 | 0x0800 | 0x8000;

    setupInterrupts();

    DMANow(3, startBGPal, ((unsigned short *)0x5000000), 512 / 2);
    DMANow(3, startBGTiles, ((CB*) 0x6000000) + 2, 11264 / 2);
    DMANow(3, startBGMap, ((SB*) 0x6000000), 2048 / 2);
    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((0) << 8) | (0 << 14);

    DMANow(3, startBG1Tiles, ((CB*) 0x6000000) + 3, 1696 / 2);
    DMANow(3, startBG1Map, ((SB*) 0x6000000) + 1, 2048 / 2);
    (*(volatile unsigned short*) 0x400000A) = ((3) << 2) | ((1) << 8) | (0 << 14);

    DMANow(3, startBG2Tiles, ((CB*) 0x6000000) + 1, 544 / 2);
    DMANow(3, startBG2Map, ((SB*) 0x6000000) + 2, 2048 / 2);
    (*(volatile unsigned short*) 0x400000C) = ((1) << 2) | ((2) << 8) | (0 << 14);

    DMANow(3, spritesheetPal, ((u16 *)0x5000200), 512 / 2);
    DMANow(3, spritesheetTiles, ((CB*) 0x6000000) + 4, 32768 / 2);

    hideSprites();

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void doStart(void) {
    if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
        current_state.initialized = 0;
        fromPause = 0;
        current_state = game_states[4];
    }

    if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
        current_state.initialized = 0;
        current_state = game_states[1];
    }

    if (bgShiftDelay == 60 * 40) {
        bg1hOff += 1;
        bgShiftDelay = 0;
    }
    if (bg1hOff >= 255) {
        bg1hOff = 0;
    }
    bgShiftDelay++;

    if (bg2ShiftDelay == 60 * 20) {
        bg2hOff += 1;
        bg2ShiftDelay = 0;
    }
    if (bg2hOff >= 255) {
        bg2hOff = 0;
    }
    bg2ShiftDelay++;

    (*(volatile unsigned short*) 0x04000014) = bg1hOff;
    (*(volatile unsigned short*) 0x04000018) = bg2hOff;
}

void initInstructions(void) {
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12);
    hideSprites();

    DMANow(3, instructionsBGPal, ((unsigned short *)0x5000000), 512 / 2);
    DMANow(3, instructionsBGTiles, ((CB*) 0x6000000) + 2, 11680 / 2);
    DMANow(3, instructionsBGMap, ((SB*) 0x6000000), 2048 / 2);

    DMANow(3, spritesheetPal, ((u16 *)0x5000200), 512 / 2);
    DMANow(3, spritesheetTiles, ((CB*) 0x6000000) + 4, 32768 / 2);

    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((0) << 8) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    shadowOAM[1].attr0 = (0<<13) | (0<<14) | ((107) & 0xFF);
    shadowOAM[1].attr1 = (1<<14) | ((214) & 0x1FF);
    shadowOAM[1].attr2 = ((((0) * (32) + (16))) & 0x3FF) | (((5) & 0xF) <<12);

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void doInstructions(void) {
    if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
        current_state.initialized = 0;
        fromPause = 0;
        current_state = game_states[2];
    }

    if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
        current_state.initialized = 0;
        current_state = game_states[0];
    }
}

void initGame(void) {
    hideSprites();

    if (current_progress == LEVEL1) {
        DMANow(3, level1BGPal, ((unsigned short *)0x5000000), 512 / 2);
        DMANow(3, level1BGTiles, ((CB*) 0x6000000) + 2, 800 / 2);
        DMANow(3, level1BGMap, ((SB*) 0x6000000), 8192 / 2);

        DMANow(3, spritesheetPal, ((u16 *)0x5000200), 512 / 2);
        DMANow(3, spritesheetTiles, ((CB*) 0x6000000) + 4, 32768 / 2);
    } else if (current_progress == LEVEL2) {
        DMANow(3, level2BGPal, ((unsigned short *)0x5000000), 512 / 2);
        DMANow(3, level2BGTiles, ((CB*) 0x6000000) + 2, 800 / 2);
        DMANow(3, level2BGMap, ((SB*) 0x6000000), 8192 / 2);

        DMANow(3, spritesheet1Pal, ((u16 *)0x5000200), 512 / 2);
        DMANow(3, spritesheet1Tiles, ((CB*) 0x6000000) + 4, 32768 / 2);
    } else {
        DMANow(3, level3BGPal, ((unsigned short *)0x5000000), 512 / 2);
        DMANow(3, level3BGTiles, ((CB*) 0x6000000) + 2, 1312 / 2);
        DMANow(3, level3BGMap, ((SB*) 0x6000000), 8192 / 2);

        DMANow(3, spritesheet2Pal, ((u16 *)0x5000200), 512 / 2);
        DMANow(3, spritesheet2Tiles, ((CB*) 0x6000000) + 4, 32768 / 2);
    }

    originalColors[0] = ((u16 *)0x5000200)[17];
    originalColors[1] = ((u16 *)0x5000200)[22];
    originalColors[2] = ((u16 *)0x5000200)[23];

    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (1 % 4))) | (1 << 12);
    (*(volatile unsigned short*) 0x400000A) = ((2) << 2) | ((0) << 8) | (3 << 14);
    (*(volatile unsigned short*) 0x04000014) = hOff;
    (*(volatile unsigned short*) 0x04000016) = vOff;

    cheatActive = 0;

    (*(volatile unsigned short*) 0x4000008) = 0;
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    if (!fromPause) {
        playMusic();
        hOff = 36;
        vOff = 52;

        timer = 60;
        multiplier = 0;
        displayMult = 0;

        immunityActive = 0;

        initializePlayer();

        if (current_progress == LEVEL1) {
            initializeEnemies(2);
        } else if (current_progress == LEVEL2) {
            initializeEnemies(3);
        } else {
            initializeEnemies(4);
        }

        initializeHouses();

        initializeUI();

        drawNumberSprites(196, 16, score, 6, 5);

        drawGuessFeedback(0);
    }
}

void doGame(void) {
    if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
        current_state.initialized = 0;
        current_state = game_states[3];
    }

    updatePlayer(playerDelay < 1);

    if (current_progress == LEVEL1) {
        updateEnemies(2);
    } else if (current_progress == LEVEL2) {
        updateEnemies(3);
    } else {
        updateEnemies(4);
    }

    updateUI();

    if ((!(~(oldButtons) & ((1<<0))) && (~(buttons) & ((1<<0)))) && immunityDelay <= 0) {
        if ((colorAt(player.x + (player.width / 2), player.y + 2, (u8*) gameCollisionMapBitmap, 512) == 2)
            || (colorAt(player.x + (player.width) - 1, player.y + 2, (u8*) gameCollisionMapBitmap, 512) == 2)
            || (colorAt(player.x, player.y + 2, (u8*) gameCollisionMapBitmap, 512) == 2)) {

            int chosenHouse = (player.x / 48) + (((player.y + 8) / 48) * 5) - 5;

            if (chosenHouse == correctHouse) {
                playSFX(0);
                multiplier += 50;
                if (jeapordy) {
                    multiplier += 10;
                }
                if (multBoost) {
                    multiplier += 10;
                }
                chooseCorrectHouse();
                immunityColor = 0;
            } else {
                playSFX(1);
                multiplier -= 25;
                if (jeapordy) {
                    multiplier -= 10;
                }
                immunityColor = 1;
            }

            immunityActive = 1;
            immunityDelay = 1 * 60;
        }
    }



    if (immunityDelay > 0) {
        if (immunityColor == 0) {

            ((u16 *)0x5000200)[17] = 0x03E0;
            ((u16 *)0x5000200)[22] = 0x03E0;
            ((u16 *)0x5000200)[23] = 0x03E0;
            drawGuessFeedback(1);
        } else {

            ((u16 *)0x5000200)[17] = 0x001F;
            ((u16 *)0x5000200)[22] = 0x001F;
            ((u16 *)0x5000200)[23] = 0x001F;
            drawGuessFeedback(2);
        }
    } else {
        if (immunityActive) {
            immunityActive = 0;
            ((u16 *)0x5000200)[17] = originalColors[0];
            ((u16 *)0x5000200)[22] = originalColors[1];
            ((u16 *)0x5000200)[23] = originalColors[2];
            drawGuessFeedback(0);
        }
    }

    if ((!(~(oldButtons) & ((1<<9))) && (~(buttons) & ((1<<9))))) {
        if (cheatActive == 0) {
            cheatActive = 1;
        } else {
            cheatActive = 0;
        }

        if (cheatActive) {
            DMANow(3, cheatBGTiles, ((CB*) 0x6000000) + 3, 288 / 2);
            DMANow(3, cheatBGMap, ((SB*) 0x6000000) + 4, 8192 / 2);

            (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << (8 + (1 % 4))) | (1 << 12);
            (*(volatile unsigned short*) 0x4000008) = ((3) << 2) | ((4) << 8) | (3 << 14);

            (*(volatile unsigned short*) 0x04000010) = hOff + ((4 - (correctHouse % 5)) * 48);
            (*(volatile unsigned short*) 0x04000012) = vOff + ((4 - (correctHouse / 5)) * 48);
        } else {
            (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (1 % 4))) | (1 << 12);
            (*(volatile unsigned short*) 0x4000008) = 0;
            (*(volatile unsigned short*) 0x04000010) = 0;
            (*(volatile unsigned short*) 0x04000012) = 0;
        }
    }

    drawPlayer();

    if (current_progress == LEVEL1) {
        drawEnemies(2);
        drawHouses(2);
        drawCorrectHouse(2);
    } else if (current_progress == LEVEL2) {
        drawEnemies(3);
        drawHouses(3);
        drawCorrectHouse(3);
    } else {
        drawEnemies(4);
        drawHouses(4);
        drawCorrectHouse(4);
    }

    drawUI();
    drawNumberSprites(196, 16, score, 6, 5);

    if (timerDelay == 60 - 1) {
        timer--;
        if (multiplier > 0) multiplier -= 2;
    }

    if (multiplier > 0 && scoreDelay >= (100 - multiplier)) {
        score += 5;
        if (scoreBoost) {
            score += 1;
        }
        scoreDelay = 0;
    }

    if (multiplier > 100) {
        multiplier = 100;
    }

    if (multiplier < 0) {
        multiplier = 0;
    }

    if (score > 99999) {
        score = 99999;
    }

    if (displayMult < multiplier) {
        displayMult++;
    } else if (displayMult > multiplier) {
        displayMult--;
    } else {
        displayMult = multiplier;
    }

    if (timer < 0) {
        current_state.initialized = 0;
        current_state = game_states[4];
        hOff = 0;
        vOff = 0;
        (*(volatile unsigned short*) 0x04000014) = hOff;
        (*(volatile unsigned short*) 0x04000016) = vOff;
        hideSprites();
        if (current_progress == LEVEL1) {
            current_progress = MENU1;
        } else if (current_progress == LEVEL2) {
            current_progress = MENU2;
        } else {
            current_progress = ENDING;
            highScore = score;
        }
        playMusic();
        return;
    }

    playerDelay = (playerDelay + 1) % 2;
    timerDelay = (timerDelay + 1) % 60;
    scoreDelay = (scoreDelay + 1) % 100;
    if (immunityDelay > 0) immunityDelay--;

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);

    if (cheatActive) {
        (*(volatile unsigned short*) 0x04000010) = hOff + ((4 - (correctHouse % 5)) * 48);
        (*(volatile unsigned short*) 0x04000012) = vOff + ((4 - (correctHouse / 5)) * 48);
    }
    (*(volatile unsigned short*) 0x04000014) = hOff;
    (*(volatile unsigned short*) 0x04000016) = vOff;
}

void initPause(void) {
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12);

    hideSprites();

    DMANow(3, pausePal, ((unsigned short *)0x5000000), 512 / 2);
    DMANow(3, pauseTiles, ((CB*) 0x6000000) + 2, 9792 / 2);
    DMANow(3, pauseMap, ((SB*) 0x6000000), 2048 / 2);

    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((0) << 8) | (0 << 14);

    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void doPause(void) {
    if ((!(~(oldButtons) & ((1<<2))) && (~(buttons) & ((1<<2))))) {
        current_state.initialized = 0;
        fromPause = 1;
        current_state = game_states[2];
    }
}

void initMenu(void) {
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12);
    hideSprites();

    dialogueCount = 0;
    dialogueMax = 0;
    buttonActive = 0;
    buttonPos = 0;
    textDelay = 0;
    charIndex = 0;
    showingDialogue = 1;

    DMANow(3, menuPal, ((unsigned short *)0x5000000), 512 / 2);
    DMANow(3, menuTiles, ((CB*) 0x6000000) + 2, 3104 / 2);
    DMANow(3, menuMap, ((SB*) 0x6000000), 2048 / 2);

    if (current_progress == OPENING) {
        dialogueMax = 7;
        buttonActive = 0;
        currentDialogueList = openingDialogue;
        currentDialogueSizes = openingDialogueSizes;
    } else if (current_progress == MENU1) {
        dialogueMax = 6;
        buttonActive = 1;
        currentDialogueList = menu1Dialogue;
        currentDialogueSizes = menu1DialogueSizes;
        currentButtonOptions = menu1Options;
        currentOptionSizes = menu1OptionSizes;
    } else if (current_progress == MENU2) {
        dialogueMax = 5;
        buttonActive = 1;
        currentDialogueList = menu2Dialogue;
        currentDialogueSizes = menu2DialogueSizes;
        currentButtonOptions = menu2Options;
        currentOptionSizes = menu2OptionSizes;
    } else {
        dialogueMax = 6;
        buttonActive = 0;
        currentDialogueList = endingDialogue;
        currentDialogueSizes = endingDialogueSizes;
    }

    DMANow(3, menuSpritesheetPal, ((u16 *)0x5000200), 512 / 2);
    DMANow(3, menuSpritesheetTiles, ((CB*) 0x6000000) + 4, 32768 / 2);

    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((0) << 8) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void doMenu(void) {
    if (textDelay >= 2) {
        textDelay = 0;

        if (charIndex < currentDialogueSizes[dialogueCount] && showingDialogue && dialogueCount <= dialogueMax) {
            drawDialogue(2, 2, currentDialogueList[dialogueCount], 17, currentDialogueSizes[dialogueCount], menuMap, charIndex);
            charIndex++;
        }

        if (charIndex >= currentDialogueSizes[dialogueCount]) {
            charIndex = 0;
            showingDialogue = 0;
            dialogueCount++;

            if (dialogueCount >= dialogueMax && buttonActive != 0) {
                drawDialogue(5, 16, currentButtonOptions[0], 12, currentOptionSizes[0], menuMap, -1);
                drawDialogue(19, 16, currentButtonOptions[1], 12, currentOptionSizes[1], menuMap, -1);
            }
        }
    }

    if ((!(~(oldButtons) & ((1<<4))) && (~(buttons) & ((1<<4))))) {
        if (dialogueCount >= dialogueMax && buttonActive != 0) {
            if (buttonPos == 0) buttonPos++;
        }
    }

    if ((!(~(oldButtons) & ((1<<5))) && (~(buttons) & ((1<<5))))) {
        if (dialogueCount >= dialogueMax && buttonActive != 0) {
            if (buttonPos == 1) buttonPos--;
        }
    }

    if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {

        if (dialogueCount < dialogueMax) {
            if (showingDialogue) return;
            clearDialogue();
            showingDialogue = 1;

            return;
        }

        if (current_progress == OPENING) {
            current_progress = LEVEL1;
        } else if (current_progress == MENU1) {
            if (buttonPos == 0) {
                scoreBoost = 1;
            } else {
                jeapordy = 1;
            }
            current_progress = LEVEL2;
        } else if (current_progress == MENU2) {
            if (buttonPos = 0) {
                multBoost = 1;
            } else {
                shield = 1;
            }
            current_progress = LEVEL3;
        } else {
            current_state.initialized = 0;
            fromPause = 0;
            current_state = game_states[5];
            return;
        }
        current_state.initialized = 0;
        fromPause = 0;
        current_state = game_states[2];
    }

    if (dialogueCount >= dialogueMax && buttonActive != 0) {
        drawButton(32 + (buttonPos * 112), 116);
    }

    textDelay++;

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void initWin(void) {
    (*(volatile unsigned short *)0x4000000) = ((0) & 7) | (1 << (8 + (0 % 4))) | (1 << 12);
    playMusic();

    DMANow(3, winBGPal, ((unsigned short *)0x5000000), 512 / 2);
    DMANow(3, winBGTiles, ((CB*) 0x6000000) + 2, 12288 / 2);
    DMANow(3, winBGMap, ((SB*) 0x6000000), 2048 / 2);

    DMANow(3, spritesheetPal, ((u16 *)0x5000200), 512 / 2);
    DMANow(3, spritesheetTiles, ((CB*) 0x6000000) + 4, 32768 / 2);
    hideSprites();

    (*(volatile unsigned short*) 0x4000008) = ((2) << 2) | ((0) << 8) | (0 << 14);
    (*(volatile unsigned short*) 0x04000010) = 0;
    (*(volatile unsigned short*) 0x04000012) = 0;

    ((u16 *)0x5000200)[2] = ((u16 *)0x5000200)[0];

    drawNumberSprites(92, 88, highScore, 0, 5);

    waitForVBlank();

    DMANow(3, shadowOAM, ((OBJ_ATTR*)(0x7000000)), 128 * 4);
}

void doWin(void) {
    if ((!(~(oldButtons) & ((1<<3))) && (~(buttons) & ((1<<3))))) {
        current_state.initialized = 0;
        current_state = game_states[0];
        current_progress = OPENING;
        score = 0;
    }
}
