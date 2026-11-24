#include "text.h"
#include "sprites.h"
#include "print.h"

void drawNumberSprites(int x, int y, int num, int oamIndex, int space) {
    int digits[space];
    for (int i = 0; i < space; i++) {
        digits[i] = 0;
    }

    int curr = num;
    int count = space - 1;
    while (curr != 0) {
        digits[count] = curr % 10;
        curr /= 10;
        count--;
    }

    for (int i = 0; i < space; i++) {
        shadowOAM[oamIndex + i].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(y);
        shadowOAM[oamIndex + i].attr1 = ATTR1_TINY | ATTR1_X(x + (i * 8));
        shadowOAM[oamIndex + i].attr2 = ATTR2_TILEID(19 + (digits[i]), 5) | ATTR2_PALROW(0);
    }
}