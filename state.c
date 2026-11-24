#include "state.h"
#include "mode0.h"
#include "sprites.h"
#include "text.h"
#include "print.h"

#include "startBG.h"
#include "instructionsBG.h"
#include "gameBG.h"
#include "winBG.h"
#include "collisionBG.h"
#include "gameCollisionMap.h"
#include "overlayBG.h"

#include "spritesheet.h"

#include "player.h"
#include "houses.h"
#include "ui.h"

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

// Pause Management
int fromPause = 0;

// Game Management
int score;
int highScore = 0;
int timer;

// Fixed Point Delays
int playerDelay = 0;
int timerDelay = 0;

void driveStates(void) {
    if (!current_state.initialized && current_state.initState) {
        current_state.initState();
        current_state.initialized = 1;
    }
    current_state.doState();
}

void initStart(void) {
    DMANow(3, startBGPal, BG_PALETTE, startBGPalLen / 2);
    DMANow(3, startBGTiles, CHARBLOCK + 2, startBGTilesLen / 2);
    DMANow(3, startBGMap, SCREENBLOCK, startBGMapLen / 2);
    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
    
    DMANow(3, spritesheetPal, SPRITE_PAL, spritesheetPalLen / 2);
    DMANow(3, spritesheetTiles, CHARBLOCK + 4, spritesheetTilesLen / 2);
    
    hideSprites();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doStart(void) {
    if (BUTTON_PRESSED(BUTTON_START)) {
        current_state.initialized = 0;
        fromPause = 0;
        current_state = game_states[2];
    }

    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        current_state = game_states[1];
    }
}

void initInstructions(void) {
    DMANow(3, instructionsBGPal, BG_PALETTE, instructionsBGPalLen / 2);
    DMANow(3, instructionsBGTiles, CHARBLOCK + 2, instructionsBGTilesLen / 2);
    DMANow(3, instructionsBGMap, SCREENBLOCK, instructionsBGMapLen / 2);
    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;
}

void doInstructions(void) {
    if (BUTTON_PRESSED(BUTTON_START)) {
        current_state.initialized = 0;
        fromPause = 0;
        current_state = game_states[2];
    }

    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        current_state = game_states[0];
    }
}

void initGame(void) {
    if (!fromPause) {
        // DMANow(3, gameBGPal, BG_PALETTE, gameBGPalLen / 2);
        // DMANow(3, gameBGTiles, CHARBLOCK + 2, gameBGTilesLen / 2);
        // DMANow(3, gameBGMap, SCREENBLOCK, gameBGMapLen / 2);

        DMANow(3, collisionBGPal, BG_PALETTE, collisionBGPalLen / 2);
        DMANow(3, collisionBGTiles, CHARBLOCK + 2, collisionBGTilesLen / 2);
        DMANow(3, collisionBGMap, SCREENBLOCK, collisionBGMapLen / 2);

        hOff = STARTINGHOFF;
        vOff = STARTINGVOFF;

        REG_DISPCTL = MODE(0) | BG_ENABLE(0) | SPRITE_ENABLE;
        REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_LARGE;
        REG_BG0HOFF = hOff;
        REG_BG0VOFF = vOff;

        score = 0;
        timer = LEVEL_TIMER;

        initializePlayer();

        initializeHouses();

        initializeUI();

        drawNumberSprites(192, 0, 6, 10, 3);
        drawNumberSprites(192, 8, score, 10, 5);
    }
}

void doGame(void) {
    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        current_state = game_states[3];
    }

    updatePlayer(playerDelay < PLAYER_FRAMEDELAY);
    updateUI();

    if (BUTTON_PRESSED(BUTTON_A)) {
        if ((colorAt(player.x + (player.width / 2), player.y + 1, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)
            || (colorAt(player.x + (player.width) - 1, player.y + 1, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)
            || (colorAt(player.x, player.y + 1, (u8*) gameCollisionMapBitmap, COLLISION_MAP_WIDTH) == 2)) {
            
            int chosenHouse = (player.x / 48) + (((player.y + 8) / 48) * 5) - 5;
            
            if (chosenHouse == correctHouse) {
                score++;
                chooseCorrectHouse();
            }
        }
    }

    drawPlayer();
    drawHouses();
    drawUI();
    drawNumberSprites(192, 0, timer, 6, 3);
    drawNumberSprites(192, 8, score, 10, 5);
    drawCorrectHouse();

    if (timerDelay == SECOND_FRAMES - 1) {
        timer--;
    }

    if (timer < 0) {
        current_state.initialized = 0;
        current_state = game_states[5];
        hOff = 0;
        vOff = 0;
        REG_BG0HOFF = hOff;
        REG_BG0VOFF = vOff;
        hideSprites();
        highScore = score;
        return;
    }

    playerDelay = (playerDelay + 1) % 2;
    timerDelay = (timerDelay + 1) % 60;

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);

    REG_BG0HOFF = hOff;
    REG_BG0VOFF = vOff;
}

void initPause(void) {
    shadowOAM[PAUSE_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y((SCREENHEIGHT / 2) - 16);
    shadowOAM[PAUSE_OAMINDEX].attr1 = ATTR1_LARGE | ATTR1_X((SCREENWIDTH / 2) - 32);
    shadowOAM[PAUSE_OAMINDEX].attr2 = ATTR2_TILEID(24, 0);
}

void doPause(void) {
    if (BUTTON_PRESSED(BUTTON_SELECT)) {
        current_state.initialized = 0;
        fromPause = 1;

        shadowOAM[PAUSE_OAMINDEX].attr0 = ATTR0_HIDE;

        current_state = game_states[2];
    }

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void initMenu(void) {

}

void doMenu(void) {

}

void initWin(void) {
    DMANow(3, winBGPal, BG_PALETTE, winBGPalLen / 2);
    DMANow(3, winBGTiles, CHARBLOCK + 2, winBGTilesLen / 2);
    DMANow(3, winBGMap, SCREENBLOCK, winBGMapLen / 2);
    hideSprites();

    REG_BG0CNT = BG_CHARBLOCK(2) | BG_SCREENBLOCK(0) | BG_SIZE_SMALL;

    drawNumberSprites(100, 90, highScore, 10, 5);

    waitForVBlank();

    DMANow(3, shadowOAM, OAM, 128 * 4);
}

void doWin(void) {
    if (BUTTON_PRESSED(BUTTON_START)) {
        current_state.initialized = 0;
        current_state = game_states[0];
    }
}