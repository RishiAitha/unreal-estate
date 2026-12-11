# 0 "ui.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "ui.c"
# 1 "ui.h" 1







void initializeUI(void);
void updateUI(void);
void drawUI(void);
void drawGuessFeedback(int type);
void drawButton(int x, int y);
# 2 "ui.c" 2
# 1 "sprites.h" 1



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
# 5 "sprites.h" 2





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
# 3 "ui.c" 2
# 1 "mode0.h" 1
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
# 4 "ui.c" 2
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
extern int transitionDelay;
extern int inTransition;
extern int transitionOption;
extern int entryDelay;
extern int inEntry;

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
# 5 "ui.c" 2

Sprite sidebarPanels[3];
Sprite timerDisplay[3];
Sprite multDisplay[3];

void initializeUI(void) {
    for (int i = 0; i < 3; i++) {
        sidebarPanels[i].x = 192;
        sidebarPanels[i].y = (i * 64);
        sidebarPanels[i].width = 64;
        sidebarPanels[i].height = 64;
        sidebarPanels[i].oamIndex = 20 + i;
    }
    for (int i = 0; i < 3; i++) {
        timerDisplay[i].x = 192;
        timerDisplay[i].y = 24;
        timerDisplay[i].width = 64;
        timerDisplay[i].height = 32;
        timerDisplay[i].oamIndex = 2 + i;
    }
    for (int i = 0; i < 3; i++) {
        multDisplay[i].x = 194;
        multDisplay[i].y = 48;
        multDisplay[i].width = 32;
        multDisplay[i].height = 64;
        multDisplay[i].oamIndex = 12 + i;
    }
}

void updateUI(void) {
    timerDisplay[1].x = (192 + ((44 * timer) / 60));
    multDisplay[1].y = (48 - ((56 * displayMult) / 100));
}

void drawUI(void) {
    for (int i = 0; i < 3; i++) {
        shadowOAM[sidebarPanels[i].oamIndex].attr0 = (0<<13) | (0<<14) | ((sidebarPanels[i].y) & 0xFF) | (1<<12);
        shadowOAM[sidebarPanels[i].oamIndex].attr1 = (3<<14) | ((sidebarPanels[i].x) & 0x1FF);
        shadowOAM[sidebarPanels[i].oamIndex].attr2 = ((((24) * (32) + (24))) & 0x3FF);
    }
    for (int i = 0; i < 3; i++) {
        shadowOAM[timerDisplay[i].oamIndex].attr0 = (0<<13) | (1<<14) | ((timerDisplay[i].y) & 0xFF) | (1<<12);
        shadowOAM[timerDisplay[i].oamIndex].attr1 = (3<<14) | ((timerDisplay[i].x) & 0x1FF);
        shadowOAM[timerDisplay[i].oamIndex].attr2 = ((((12 + (4 * i)) * (32) + (24))) & 0x3FF);
    }
    for (int i = 0; i < 3; i++) {
        shadowOAM[multDisplay[i].oamIndex].attr0 = (0<<13) | (2<<14) | ((multDisplay[i].y) & 0xFF) | (1<<12);
        shadowOAM[multDisplay[i].oamIndex].attr1 = (3<<14) | ((multDisplay[i].x) & 0x1FF);
        shadowOAM[multDisplay[i].oamIndex].attr2 = ((((22) * (32) + (8 + (4 * i)))) & 0x3FF);
    }
    shadowOAM[11].attr0 = (0<<13) | (1<<14) | ((0) & 0xFF) | (1<<12);
    shadowOAM[11].attr1 = (3<<14) | ((192) & 0x1FF);
    shadowOAM[11].attr2 = ((((8) * (32) + (24))) & 0x3FF);

    shadowOAM[1].attr0 = (0<<13) | (2<<14) | ((48) & 0xFF) | (1<<12);
    shadowOAM[1].attr1 = (3<<14) | ((211) & 0x1FF);
    shadowOAM[1].attr2 = ((((14) * (32) + (20))) & 0x3FF);
}

void drawGuessFeedback(int type) {
    if (type == 0) {
        shadowOAM[5].attr0 = (0<<13) | (1<<14) | ((95) & 0xFF) | (1<<12);
        shadowOAM[5].attr1 = (2<<14) | ((211) & 0x1FF);
        shadowOAM[5].attr2 = ((((12) * (32) + (20))) & 0x3FF);
    } else {
        shadowOAM[5].attr0 = (0<<13) | (1<<14) | ((95) & 0xFF) | (1<<12);
        shadowOAM[5].attr1 = (2<<14) | ((211) & 0x1FF);
        shadowOAM[5].attr2 = ((((8 + ((type - 1) * 2)) * (32) + (20))) & 0x3FF);
    }
}

void drawButton(int x, int y) {
    shadowOAM[1].attr0 = (0<<13) | (1<<14) | ((y) & 0xFF) | (1<<12);
    shadowOAM[1].attr1 = (3<<14) | ((x) & 0x1FF);
    shadowOAM[1].attr2 = ((((0) * (32) + (0))) & 0x3FF);
}
