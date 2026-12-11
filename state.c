#include "state.h"
#include "mode0.h"
#include "sprites.h"
#include "text.h"
#include "print.h"

#include "startBG.h"
#include "startBG1.h"
#include "startBG2.h"
#include "instructionsBG.h"
#include "winBG.h"
#include "pause.h"
#include "level1BG.h"
#include "level2BG.h"
#include "level3BG.h"
#include "cheatBG.h"
#include "gameCollisionMap.h"

#include "menu.h"

#include "spritesheet.h"
#include "spritesheet1.h"
#include "spritesheet2.h"
#include "menuSpritesheet.h"

#include "player.h"
#include "houses.h"
#include "ui.h"
#include "enemy.h"

#include "dialogue.h"

#include "menuSong.h"
#include "level1Song.h"
#include "level2Song.h"
#include "level3Song.h"
#include "correctEffect.h"
#include "wrongEffect.h"
#include "sound.h"

#include "save.h"

#define PAUSE_OAMINDEX 0

// State Management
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

// Pause Management
int fromPause = 0;

// Game Management
int score = 0;
int highScore = 0;
int multiplier = 0;
int displayMult = 0;
int timer;
int immunityActive = 0;
int immunityColor;
int originalColors[3];
int cheatActive = 0;

// Fixed Point Delays
int playerDelay = 0;
int timerDelay = 0;
int scoreDelay = 0;
int immunityDelay = 0;
int bgShiftDelay = 0;
int bg2ShiftDelay = 0;
int bg1hOff = 0;
int bg2hOff = 0;
int textDelay = 0;

int transitionDelay = 0;
int inTransition = 0;
int transitionOption = 0;
int entryDelay;
int inEntry;

// Menu Management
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

// Power-Ups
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

// Save Management
DEFINE_SAVEDATA(Save)

SaveData_Save save;

void playSFX(int type) {
    int oldIme = REG_IME;
    REG_IME = 0;
    REG_TM1CNT = 0;
    DMA[2].ctrl = 0;
    REG_SOUNDCNT_H |= DSB_FIFO_RESET;

    if (type == 0) {
        currentSfxLength = VBLANK_FREQ * correctEffect_length / correctEffect_sampleRate;
        sfxTimerInterval = TIMER_INTERVAL(correctEffect_sampleRate);
        currentSfxData = correctEffect_data;
    } else {
        currentSfxLength = VBLANK_FREQ * wrongEffect_length / wrongEffect_sampleRate;
        sfxTimerInterval = TIMER_INTERVAL(wrongEffect_sampleRate);
        currentSfxData = wrongEffect_data;
    }

    REG_TM1D = sfxTimerInterval;
    REG_TM1CNT = TIMER_ON;

    DMANow(2, currentSfxData, REG_FIFO_B, DMA_AT_REFRESH | DMA_DESTINATION_FIXED | DMA_32 | DMA_REPEAT);

    sfxStartTime = vBlankCount;
    REG_IME = oldIme;
}

void playMusic(void) {
    int oldIme = REG_IME;
    REG_IME = 0;
    REG_TM0CNT = 0;

    if (current_state.state != GAME) {
        currentMusicLength = VBLANK_FREQ * menuSong_length / menuSong_sampleRate;
        songTimerInterval = TIMER_INTERVAL(menuSong_sampleRate);
        currentSongData = menuSong_data;
    } else if (current_progress == LEVEL1) {
        currentMusicLength = VBLANK_FREQ * level1Song_length / level1Song_sampleRate;
        songTimerInterval = TIMER_INTERVAL(level1Song_sampleRate);
        currentSongData = level1Song_data;
    } else if (current_progress == LEVEL2) {
        currentMusicLength = VBLANK_FREQ * level2Song_length / level2Song_sampleRate;
        songTimerInterval = TIMER_INTERVAL(level2Song_sampleRate);
        currentSongData = level2Song_data;
    } else {
        currentMusicLength = VBLANK_FREQ * level3Song_length / level3Song_sampleRate;
        songTimerInterval = TIMER_INTERVAL(level3Song_sampleRate);
        currentSongData = level3Song_data;
    }

    REG_TM0D = songTimerInterval;
    REG_TM0CNT = TIMER_ON;

    DMANow(1, currentSongData, REG_FIFO_A, DMA_AT_REFRESH | DMA_DESTINATION_FIXED | DMA_32 | DMA_REPEAT);

    musicStartTime = vBlankCount;
    REG_IME = oldIme;
}

void interruptHandler(void) {
    REG_IME = 0;
    if (REG_IF & INT_VBLANK) {
        vBlankCount++;
        if ((vBlankCount - musicStartTime) >= currentMusicLength) {
            playMusic();
        }
        if (currentSfxLength > 0 && (vBlankCount - sfxStartTime) >= currentSfxLength) {
            REG_TM1CNT = 0;
            DMA[2].ctrl = 0;
            REG_SOUNDCNT_H |= DSB_FIFO_RESET;
            currentSfxLength = 0;
        }
    }
    
    REG_IF = REG_IF;
    REG_IME = 1;
}

void setupInterrupts(void) {
    REG_IME = 0;
    REG_INTERRUPT = interruptHandler;
    REG_IE |= INT_VBLANK;
    REG_DISPSTAT |= DISPSTAT_VBLANK_IRQ;
    REG_IME = 1;
}

void driveStates(void) {
    if (!current_state.initialized && current_state.initState) {
        current_state.initState();
        current_state.initialized = 1;
    }
    current_state.doState();
}

void initStart(void) {
    save = load_Save_from_ram();

    if (save.hasData) {
        highScore = save.data.highScore;
    } else {
        Save newSave = {0};
        save.data = newSave;
        save_Save_to_ram(&newSave);
    }

    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | BG_ENABLE(1) | BG_ENABLE(2) | SPRITE_ENABLE;

    REG_SOUNDCNT_L = 0;
    REG_SOUNDCNT_X = SND_ENABLED;
    REG_SOUNDCNT_H = SND_OUTPUT_RATIO_100 | DSA_OUTPUT_RATIO_100 | DSB_OUTPUT_RATIO_50 | DSA_OUTPUT_TO_BOTH | DSB_OUTPUT_TO_BOTH | DSA_TIMER0 | DSB_TIMER1 | DSA_FIFO_RESET | DSB_FIFO_RESET;

    setupInterrupts();

    DMANow(3, startBGPal, BG_PALETTE, startBGPalLen / 2);
    DMANow(3, startBGTiles, CHARBLOCK + 2, startBGTilesLen / 2);
    DMANow(3, startBGMap, SCREENBLOCK, startBGMapLen / 2);
    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
    
    DMANow(3, startBG1Tiles, CHARBLOCK + 3, startBG1TilesLen / 2);
    DMANow(3, startBG1Map, SCREENBLOCK + 1, startBG1MapLen / 2);
    REG_BG1CNT = BG_CHARBLOCK(3) | BG_SCREENBLOCK(1) | BG_SIZE_SMALL;

    DMANow(3, startBG2Tiles, CHARBLOCK + 1, startBG2TilesLen / 2);
    DMANow(3, startBG2Map, SCREENBLOCK + 2, startBG2MapLen / 2);
    REG_BG2CNT = BG_CHARBLOCK(1) | BG_SCREENBLOCK(2) | BG_SIZE_SMALL;

    DMANow(3, spritesheetPal, SPRITE_PAL, spritesheetPalLen / 2);
    DMANow(3, spritesheetTiles, CHARBLOCK + 4, spritesheetTilesLen / 2);

    transitionDelay = 0;
    inTransition = 0;
    transitionOption = 0;
    entryDelay = TRANSITION_FRAMES;
    inEntry = 1;
    REG_BG0CNT |= (1 << 6);
    REG_BG1CNT |= (1 << 6);
    REG_BG2CNT |= (1 << 6);
    REG_MOSAIC = 15 | (15 << 4) | (15 << 8) | (15 << 12);
    
    hideSprites();

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doStart(void) {
    if (inEntry) {
        entryDelay -= 1;
        int mosaic = (entryDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (entryDelay <= 0) {
            inEntry = 0;
        }
        waitForVBlank();
        return;
    }

    if (inTransition) {
        transitionDelay += 1;
        int mosaic = (transitionDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (transitionDelay == TRANSITION_FRAMES) {

            if (transitionOption == 1) {
                current_state.initialized = 0;
                fromPause = 0;
                current_state = game_states[4];
            } else {
                current_state.initialized = 0;
                current_state = game_states[1];
            }

            transitionDelay = 0;
            inTransition = 0;
        }
        waitForVBlank();
        return;
    }

    if (BUTTON_PRESSED(BUTTON_START)) {
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 1;
            REG_BG0CNT |= (1 << 6);
            REG_BG1CNT |= (1 << 6);
            REG_BG2CNT |= (1 << 6);
        }
    }

    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 2;
            REG_BG0CNT |= (1 << 6);
            REG_BG1CNT |= (1 << 6);
            REG_BG2CNT |= (1 << 6);
        }
    }

    if (bgShiftDelay == SECOND_FRAMES * 40) {
        bg1hOff += 1;
        bgShiftDelay = 0;
    }
    if (bg1hOff >= 255) {
        bg1hOff = 0;
    }
    bgShiftDelay++;

    if (bg2ShiftDelay == SECOND_FRAMES * 20) {
        bg2hOff += 1;
        bg2ShiftDelay = 0;
    }
    if (bg2hOff >= 255) {
        bg2hOff = 0;
    }
    bg2ShiftDelay++;

    REG_BG1HOFF = bg1hOff;
    REG_BG2HOFF = bg2hOff;
}

void initInstructions(void) {
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE;
    hideSprites();

    DMANow(3, instructionsBGPal, BG_PALETTE, instructionsBGPalLen / 2);
    DMANow(3, instructionsBGTiles, CHARBLOCK + 2, instructionsBGTilesLen / 2);
    DMANow(3, instructionsBGMap, SCREENBLOCK, instructionsBGMapLen / 2);

    DMANow(3, spritesheetPal, SPRITE_PAL, spritesheetPalLen / 2);
    DMANow(3, spritesheetTiles, CHARBLOCK + 4, spritesheetTilesLen / 2);

    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    shadowOAM[1].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(107) | ATTR0_MOSAIC;
    shadowOAM[1].attr1 = ATTR1_SMALL | ATTR1_X(214);
    shadowOAM[1].attr2 = ATTR2_TILEID(16, 0) | ATTR2_PALROW(5);

    transitionDelay = 0;
    inTransition = 0;
    transitionOption = 0;
    entryDelay = TRANSITION_FRAMES;
    inEntry = 1;
    REG_BG0CNT |= (1 << 6);
    REG_MOSAIC = 15 | (15 << 4) | (15 << 8) | (15 << 12);

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doInstructions(void) {
    if (inEntry) {
        entryDelay -= 1;
        int mosaic = (entryDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (entryDelay <= 0) {
            inEntry = 0;
        }
        waitForVBlank();
        return;
    }
    
    if (inTransition) {
        transitionDelay += 1;
        int mosaic = (transitionDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (transitionDelay == TRANSITION_FRAMES) {

            if (transitionOption == 1) {
                current_state.initialized = 0;
                fromPause = 0;
                current_state = game_states[4];
            } else {
                current_state.initialized = 0;
                current_state = game_states[0];
            }

            transitionDelay = 0;
            inTransition = 0;
        }
        waitForVBlank();
        return;
    }

    if (BUTTON_PRESSED(BUTTON_START)) {
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 1;
            REG_BG0CNT |= (1 << 6);
        }
    }

    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 2;
            REG_BG0CNT |= (1 << 6);
        }
    }
}

void initGame(void) {
    hideSprites();

    if (current_progress == LEVEL1) {
        DMANow(3, level1BGPal, BG_PALETTE, level1BGPalLen / 2);
        DMANow(3, level1BGTiles, CHARBLOCK + 2, level1BGTilesLen / 2);
        DMANow(3, level1BGMap, SCREENBLOCK, level1BGMapLen / 2);

        DMANow(3, spritesheetPal, SPRITE_PAL, spritesheetPalLen / 2);
        DMANow(3, spritesheetTiles, CHARBLOCK + 4, spritesheetTilesLen / 2);
    } else if (current_progress == LEVEL2) {
        DMANow(3, level2BGPal, BG_PALETTE, level2BGPalLen / 2);
        DMANow(3, level2BGTiles, CHARBLOCK + 2, level2BGTilesLen / 2);
        DMANow(3, level2BGMap, SCREENBLOCK, level2BGMapLen / 2);

        DMANow(3, spritesheet1Pal, SPRITE_PAL, spritesheet1PalLen / 2);
        DMANow(3, spritesheet1Tiles, CHARBLOCK + 4, spritesheet1TilesLen / 2);
    } else {
        DMANow(3, level3BGPal, BG_PALETTE, level3BGPalLen / 2);
        DMANow(3, level3BGTiles, CHARBLOCK + 2, level3BGTilesLen / 2);
        DMANow(3, level3BGMap, SCREENBLOCK, level3BGMapLen / 2);

        DMANow(3, spritesheet2Pal, SPRITE_PAL, spritesheet2PalLen / 2);
        DMANow(3, spritesheet2Tiles, CHARBLOCK + 4, spritesheet2TilesLen / 2);
    }

    originalColors[0] = SPRITE_PAL[17];
    originalColors[1] = SPRITE_PAL[22];
    originalColors[2] = SPRITE_PAL[23];

    REG_DISPCTL = MODE(0) | BG_ENABLE(1) | SPRITE_ENABLE;
    REG_BG1CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_LARGE;

    cheatActive = 0;

    REG_BG0CNT = 0;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    if (!fromPause) {
        playMusic();
        hOff = STARTINGHOFF;
        vOff = STARTINGVOFF;

        timer = LEVEL_TIMER;
        multiplier = 0;
        displayMult = 0;

        immunityActive = 0;
        timerDelay = 0;
        immunityDelay = 0;

        transitionDelay = 0;
        inTransition = 0;
        transitionOption = 0;
        entryDelay = TRANSITION_FRAMES;
        inEntry = 1;
        REG_BG0CNT |= (1 << 6);
        REG_BG1CNT |= (1 << 6);
        REG_MOSAIC = 15 | (15 << 4) | (15 << 8) | (15 << 12);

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

    // draw everything once for screen transition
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

    waitForVBlank();

    REG_BG1HOFF = hOff;
    REG_BG1VOFF = vOff;

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doGame(void) {
    if (inEntry) {
        entryDelay -= 1;
        int mosaic = (entryDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (entryDelay <= 0) {
            inEntry = 0;
        }
        waitForVBlank();
        return;
    }

    if (inTransition) {
        transitionDelay += 1;
        int mosaic = (transitionDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (transitionDelay == TRANSITION_FRAMES) {

            if (transitionOption == 1) {
                current_state.initialized = 0;
                current_state = game_states[4];
                hOff = 0;
                vOff = 0;
                REG_BG1HOFF = hOff;
                REG_BG1VOFF = vOff;
                hideSprites();
                if (current_progress == LEVEL1) {
                    current_progress = MENU1;
                } else if (current_progress == LEVEL2) {
                    current_progress = MENU2;
                } else {
                    current_progress = ENDING;
                    if (score > highScore) {
                        highScore = score;
                        Save newSave = {highScore};
                        save.data = newSave;
                        save_Save_to_ram(&newSave);
                    }
                }
                playMusic();
            }

            transitionDelay = 0;
            inTransition = 0;
        }
        waitForVBlank();
        return;
    }

    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        current_state = game_states[3];
    }

    updatePlayer(playerDelay < PLAYER_FRAMEDELAY);

    if (current_progress == LEVEL1) {
        updateEnemies(2);
    } else if (current_progress == LEVEL2) {
        updateEnemies(3);
    } else {
        updateEnemies(4);
    }
    
    updateUI();

    if (BUTTON_PRESSED(BUTTON_A) && immunityDelay <= 0) {
        if ((colorAt(player.x + (player.width / 2), player.y + 2, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)
            || (colorAt(player.x + (player.width) - 1, player.y + 2, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)
            || (colorAt(player.x, player.y + 2, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)) {
            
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
            immunityDelay = 1 * SECOND_FRAMES;
        }
    }

    // PALETTE MODIFICATION
    // 17, 22, 23
    if (immunityDelay > 0) {
        if (immunityColor == 0) {
            // green
            SPRITE_PAL[17] = GREEN;
            SPRITE_PAL[22] = GREEN;
            SPRITE_PAL[23] = GREEN;
            drawGuessFeedback(1);
        } else {
            // red
            SPRITE_PAL[17] = RED;
            SPRITE_PAL[22] = RED;
            SPRITE_PAL[23] = RED;
            drawGuessFeedback(2);
        }
    } else {
        if (immunityActive) {
            immunityActive = 0;
            SPRITE_PAL[17] = originalColors[0];
            SPRITE_PAL[22] = originalColors[1];
            SPRITE_PAL[23] = originalColors[2];
            drawGuessFeedback(0);
        }
    }

    if (BUTTON_PRESSED(BUTTON_LSHOULDER)) {
        if (cheatActive == 0) {
            cheatActive = 1;
        } else {
            cheatActive = 0;
        }

        if (cheatActive) {
            DMANow(3, cheatBGTiles, CHARBLOCK + 3, cheatBGTilesLen / 2);
            DMANow(3, cheatBGMap, SCREENBLOCK + 4, cheatBGMapLen / 2);

            REG_DISPCTL = MODE(0) | BG_ENABLE(0) | BG_ENABLE(1) | SPRITE_ENABLE;
            REG_BG0CNT = BG_CHARBLOCK(3) | BG_SCREENBLOCK(4) | BG_SIZE_LARGE;

            REG_BG0HOFF = hOff + ((4 - (correctHouse % 5)) * 48);
            REG_BG0VOFF = vOff + ((4 - (correctHouse / 5)) * 48);
        } else {
            REG_DISPCTL = MODE(0) | BG_ENABLE(1) | SPRITE_ENABLE;
            REG_BG0CNT = 0;
            REG_BG0HOFF = 0;
            REG_BG0VOFF = 0;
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
    
    if (timerDelay == SECOND_FRAMES - 1) { // EVERY SECOND
        timer--;
        if (multiplier > 0) multiplier -= 2;
    }

    if (multiplier > 0 && scoreDelay >= (MAX_MULT - multiplier)) {
        score += 5;
        if (scoreBoost) {
            score += 1;
        }
        scoreDelay = 0;
    }

    if (multiplier > MAX_MULT) {
        multiplier = MAX_MULT;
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
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 1;
            REG_BG0CNT |= (1 << 6);
            REG_BG1CNT |= (1 << 6);
        }
    }

    playerDelay = (playerDelay + 1) % 2;
    timerDelay = (timerDelay + 1) % 60;
    scoreDelay = (scoreDelay + 1) % MAX_MULT;
    if (immunityDelay > 0) immunityDelay--;

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);

    if (cheatActive) {
        REG_BG0HOFF = hOff + ((4 - (correctHouse % 5)) * 48);
        REG_BG0VOFF = vOff + ((4 - (correctHouse / 5)) * 48);
    }
    REG_BG1HOFF = hOff;
    REG_BG1VOFF = vOff;
}

void initPause(void) {
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE;
    
    hideSprites();

    DMANow(3, pausePal, BG_PALETTE, pausePalLen / 2);
    DMANow(3, pauseTiles, CHARBLOCK + 2, pauseTilesLen / 2);
    DMANow(3, pauseMap, SCREENBLOCK, pauseMapLen / 2);
    
    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;

    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doPause(void) {
    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        fromPause = 1;
        current_state = game_states[2];
    }
}

void initMenu(void) {
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE;
    hideSprites();

    dialogueCount = 0;
    dialogueMax = 0;
    buttonActive = 0;
    buttonPos = 0;
    textDelay = 0;
    charIndex = 0;
    showingDialogue = 1;

    DMANow(3, menuPal, BG_PALETTE, menuPalLen / 2);
    DMANow(3, menuTiles, CHARBLOCK + 2, menuTilesLen / 2);
    DMANow(3, menuMap, SCREENBLOCK, menuMapLen / 2);

    if (current_progress == OPENING) {
        dialogueMax = OPENING_DIALOGUE_COUNT;
        buttonActive = 0;
        currentDialogueList = openingDialogue;
        currentDialogueSizes = openingDialogueSizes;
    } else if (current_progress == MENU1) {
        dialogueMax = MENU1_DIALOGUE_COUNT;
        buttonActive = 1;
        currentDialogueList = menu1Dialogue;
        currentDialogueSizes = menu1DialogueSizes;
        currentButtonOptions = menu1Options;
        currentOptionSizes = menu1OptionSizes;
    } else if (current_progress == MENU2) {
        dialogueMax = MENU2_DIALOGUE_COUNT;
        buttonActive = 1;
        currentDialogueList = menu2Dialogue;
        currentDialogueSizes = menu2DialogueSizes;
        currentButtonOptions = menu2Options;
        currentOptionSizes = menu2OptionSizes;
    } else {
        dialogueMax = ENDING_DIALOGUE_COUNT;
        buttonActive = 0;
        currentDialogueList = endingDialogue;
        currentDialogueSizes = endingDialogueSizes;
    }

    DMANow(3, menuSpritesheetPal, SPRITE_PAL, menuSpritesheetPalLen / 2);
    DMANow(3, menuSpritesheetTiles, CHARBLOCK + 4, menuSpritesheetTilesLen / 2);

    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    transitionDelay = 0;
    inTransition = 0;
    transitionOption = 0;
    entryDelay = TRANSITION_FRAMES;
    inEntry = 1;
    REG_BG0CNT |= (1 << 6);
    REG_MOSAIC = 15 | (15 << 4) | (15 << 8) | (15 << 12);

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doMenu(void) {
    if (inEntry) {
        entryDelay -= 1;
        int mosaic = (entryDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (entryDelay <= 0) {
            inEntry = 0;
        }
        waitForVBlank();
        return;
    }

    if (inTransition) {
        transitionDelay += 1;
        int mosaic = (transitionDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (transitionDelay == TRANSITION_FRAMES) {

            if (transitionOption == 1) {
                current_state.initialized = 0;
                fromPause = 0;
                current_state = game_states[2];
            } else {
                current_state.initialized = 0;
                fromPause = 0;
                current_state = game_states[5];
            }

            transitionDelay = 0;
            inTransition = 0;
        }
        waitForVBlank();
        return;
    }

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

    if (BUTTON_PRESSED(BUTTON_RIGHT)) {
        if (dialogueCount >= dialogueMax && buttonActive != 0) {
            if (buttonPos == 0) buttonPos++;
        }
    }

    if (BUTTON_PRESSED(BUTTON_LEFT)) {
        if (dialogueCount >= dialogueMax && buttonActive != 0) {
            if (buttonPos == 1) buttonPos--;
        }
    }

    if (BUTTON_PRESSED(BUTTON_START)) {

        if (inTransition) return;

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
            if (buttonPos == 0) {
                multBoost = 1;
            } else {
                shield = 1;
            }
            current_progress = LEVEL3;
        } else {
            if (!inTransition) {
                inTransition = 1;
                transitionOption = 2;
                REG_BG0CNT |= (1 << 6);
            }
            return;
        }

        if (!inTransition) {
            inTransition = 1;
            transitionOption = 1;
            REG_BG0CNT |= (1 << 6);
        }
    }

    if (dialogueCount >= dialogueMax && buttonActive != 0) {
        drawButton(32 + (buttonPos * 112), 116);
    }

    textDelay++;

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void initWin(void) {
    REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE;
    playMusic();

    DMANow(3, winBGPal, BG_PALETTE, winBGPalLen / 2);
    DMANow(3, winBGTiles, CHARBLOCK + 2, winBGTilesLen / 2);
    DMANow(3, winBGMap, SCREENBLOCK, winBGMapLen / 2);

    DMANow(3, spritesheetPal, SPRITE_PAL, spritesheetPalLen / 2);
    DMANow(3, spritesheetTiles, CHARBLOCK + 4, spritesheetTilesLen / 2);
    hideSprites();

    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
    REG_BG0HOFF = 0;
    REG_BG0VOFF = 0;

    transitionDelay = 0;
    inTransition = 0;
    transitionOption = 0;
    entryDelay = TRANSITION_FRAMES;
    inEntry = 1;
    REG_BG0CNT |= (1 << 6);
    REG_MOSAIC = 15 | (15 << 4) | (15 << 8) | (15 << 12);

    SPRITE_PAL[2] = SPRITE_PAL[0];

    drawNumberSprites(92, 88, highScore, 0, 5);

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doWin(void) {
    if (inEntry) {
        entryDelay -= 1;
        int mosaic = (entryDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (entryDelay <= 0) {
            inEntry = 0;
        }
        waitForVBlank();
        return;
    }

    if (inTransition) {
        transitionDelay += 1;
        int mosaic = (transitionDelay * 15) / TRANSITION_FRAMES;
        REG_MOSAIC = mosaic | (mosaic << 4) | (mosaic << 8) | (mosaic << 12);
        if (transitionDelay == TRANSITION_FRAMES) {

            if (transitionOption == 1) {
                current_state.initialized = 0;
                current_state = game_states[0];
                current_progress = OPENING;
                score = 0;
                scoreBoost = 0;
                jeapordy = 0;
                multBoost = 0;
                shield = 0;
            }

            transitionDelay = 0;
            inTransition = 0;
        }
        waitForVBlank();
        return;
    }

    if (BUTTON_PRESSED(BUTTON_START)) {
        if (!inTransition) {
            inTransition = 1;
            transitionOption = 1;
            REG_BG0CNT |= (1 << 6);
        }
    }
}