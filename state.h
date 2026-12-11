#ifndef STATE_H
#define STATE_H

#define STARTINGHOFF 36
#define STARTINGVOFF 52
#define SECOND_FRAMES 60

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

#define LEVEL_TIMER 60
#define MAX_MULT 100
#define TRANSITION_FRAMES 30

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

// Sound
extern int musicStartTime;
extern int songTimerInterval;
extern int currentMusicLength;
extern const signed char* currentSongData;
extern int vBlankCount;
extern int sfxStartTime;
extern int sfxTimerInterval;
extern int currentSfxLength;
extern const signed char* currentSfxData;

// Power-Ups
extern int scoreBoost;
extern int jeapordy;
extern int multBoost;
extern int shield;

#endif