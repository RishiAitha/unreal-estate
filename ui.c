#include "ui.h"
#include "sprites.h"
#include "mode0.h"
#include "state.h"

Sprite sidebarPanels[SIDEBAR_PANELS_COUNT];
Sprite timerDisplay[TIMER_DISPLAY_COUNT];
Sprite multDisplay[MULT_DISPLAY_COUNT];

void initializeUI(void) {
    for (int i = 0; i < SIDEBAR_PANELS_COUNT; i++) {
        sidebarPanels[i].x = 192;
        sidebarPanels[i].y = (i * 64);
        sidebarPanels[i].width = 64;
        sidebarPanels[i].height = 64;
        sidebarPanels[i].oamIndex = 20 + i;
    }
    for (int i = 0; i < TIMER_DISPLAY_COUNT; i++) {
        timerDisplay[i].x = 192;
        timerDisplay[i].y = 24;
        timerDisplay[i].width = 64;
        timerDisplay[i].height = 32;
        timerDisplay[i].oamIndex = 2 + i;
    }
    for (int i = 0; i < MULT_DISPLAY_COUNT; i++) {
        multDisplay[i].x = 194;
        multDisplay[i].y = 48;
        multDisplay[i].width = 32;
        multDisplay[i].height = 64;
        multDisplay[i].oamIndex = 12 + i;
    }
}

void updateUI(void) {
    timerDisplay[1].x = (192 + ((44 * timer) / LEVEL_TIMER));
    multDisplay[1].y = (48 - ((56 * displayMult) / MAX_MULT));
}

void drawUI(void) {
    for (int i = 0; i < SIDEBAR_PANELS_COUNT; i++) {
        shadowOAM[sidebarPanels[i].oamIndex].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(sidebarPanels[i].y) | ATTR0_MOSAIC;
        shadowOAM[sidebarPanels[i].oamIndex].attr1 = ATTR1_LARGE | ATTR1_X(sidebarPanels[i].x);
        shadowOAM[sidebarPanels[i].oamIndex].attr2 = ATTR2_TILEID(24, 24);
    }
    for (int i = 0; i < TIMER_DISPLAY_COUNT; i++) {
        shadowOAM[timerDisplay[i].oamIndex].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y(timerDisplay[i].y) | ATTR0_MOSAIC;
        shadowOAM[timerDisplay[i].oamIndex].attr1 = ATTR1_LARGE | ATTR1_X(timerDisplay[i].x);
        shadowOAM[timerDisplay[i].oamIndex].attr2 = ATTR2_TILEID(24, 12 + (4 * i));
    }
    for (int i = 0; i < MULT_DISPLAY_COUNT; i++) {
        shadowOAM[multDisplay[i].oamIndex].attr0 = ATTR0_4BPP | ATTR0_TALL | ATTR0_Y(multDisplay[i].y) | ATTR0_MOSAIC;
        shadowOAM[multDisplay[i].oamIndex].attr1 = ATTR1_LARGE | ATTR1_X(multDisplay[i].x);
        shadowOAM[multDisplay[i].oamIndex].attr2 = ATTR2_TILEID(8 + (4 * i), 22);
    }
    shadowOAM[SCORE_LABEL_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y(0) | ATTR0_MOSAIC;
    shadowOAM[SCORE_LABEL_OAMINDEX].attr1 = ATTR1_LARGE | ATTR1_X(192);
    shadowOAM[SCORE_LABEL_OAMINDEX].attr2 = ATTR2_TILEID(24, 8);

    shadowOAM[CHARACTER_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_TALL | ATTR0_Y(48) | ATTR0_MOSAIC;
    shadowOAM[CHARACTER_OAMINDEX].attr1 = ATTR1_LARGE | ATTR1_X(211);
    shadowOAM[CHARACTER_OAMINDEX].attr2 = ATTR2_TILEID(20, 14);
}

void drawGuessFeedback(int type) {
    if (type == 0) {
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y(95) | ATTR0_MOSAIC;
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr1 = ATTR1_MEDIUM | ATTR1_X(211);
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr2 = ATTR2_TILEID(20, 12);
    } else {
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y(95) | ATTR0_MOSAIC;
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr1 = ATTR1_MEDIUM | ATTR1_X(211);
        shadowOAM[GUESS_FEEDBACK_OAMINDEX].attr2 = ATTR2_TILEID(20, 8 + ((type - 1) * 2));
    }
}

void drawButton(int x, int y) {
    shadowOAM[1].attr0 = ATTR0_4BPP | ATTR0_WIDE | ATTR0_Y(y) | ATTR0_MOSAIC;
    shadowOAM[1].attr1 = ATTR1_LARGE | ATTR1_X(x);
    shadowOAM[1].attr2 = ATTR2_TILEID(0, 0);
}