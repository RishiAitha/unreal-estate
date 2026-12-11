#include "text.h"
#include "sprites.h"
#include "print.h"
#include "mode0.h"
#include "menu.h"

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
        shadowOAM[oamIndex + i].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(y) | ATTR0_MOSAIC;
        shadowOAM[oamIndex + i].attr1 = ATTR1_TINY | ATTR1_X(x + (i * 8));
        shadowOAM[oamIndex + i].attr2 = ATTR2_TILEID(19 + (digits[i]), 6) | ATTR2_PALROW(0);
    }
}

void drawDialogue(int x, int y, char* c, int width, int size, const unsigned short* map, int index) {
    if (index == -1) {
        for (int i = 0; i < size; i++) {
            char curr = c[i];
            int pos = getCharacterPos(curr);
            int newX = x + (i % width);
            int newY = y + (i / width);
            int charX = pos % 13;
            int charY = 20 + (pos / 13);
            if (curr == ' ') {
                charY = 19;
            }
            SCREENBLOCK->tilemap[OFFSET(newX, newY, 32)] = map[OFFSET(charX, charY, 32)];
        }
    } else {
        char curr = c[index];
        int pos = getCharacterPos(curr);
        int newX = x + (index % width);
        int newY = y + (index / width);
        int charX = pos % 13;
        int charY = 20 + (pos / 13);
        if (curr == ' ') {
            charY = 19;
        }
        SCREENBLOCK->tilemap[OFFSET(newX, newY, 32)] = map[OFFSET(charX, charY, 32)];
    }
}

void clearDialogue() {
    drawDialogue(2, 2, "                                                                                                                                                                                           ", 17, 187, menuMap, -1);
}

int getCharacterPos(char c) {
    if (c >= 65 && c <= 90) {
        return c - 65;
    } else if (c >= 48 && c <= 57) {
        return c - 48 + 26;
    } else if (c == '!') {
        return 36;
    } else if (c == ',') {
        return 37;
    } else if (c == '.') {
        return 38;
    } else if (c == ' ') {
        return 39;
    }
    return c;
}