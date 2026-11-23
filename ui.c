#include "ui.h"
#include "sprites.h"
#include "mode0.h"

Sprite sidebarPanels[SIDEBAR_PANELS_COUNT];

void initializeUI(void) {
    for (int i = 0; i < SIDEBAR_PANELS_COUNT; i++) {
        sidebarPanels[i].x = 176;
        sidebarPanels[i].y = (i * 64);
        sidebarPanels[i].width = 64;
        sidebarPanels[i].height = 64;
        sidebarPanels[i].oamIndex = 107 + i;
    }
}

void updateUI(void) {

}

void drawUI(void) {
    for (int i = 0; i < SIDEBAR_PANELS_COUNT; i++) {
        shadowOAM[sidebarPanels[i].oamIndex].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(sidebarPanels[i].y);
        shadowOAM[sidebarPanels[i].oamIndex].attr1 = ATTR1_LARGE | ATTR1_X(sidebarPanels[i].x);
        shadowOAM[sidebarPanels[i].oamIndex].attr2 = ATTR2_TILEID(24, 24);
    }
}