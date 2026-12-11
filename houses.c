#include <stdlib.h>
#include "houses.h"
#include "sprites.h"
#include "mode0.h"
#include "print.h"
#include <stdio.h>

House houses[HOUSES_COUNT];

int correctHouse;
int oldCorrectHouse;

void initializeHouses(void) {
    int oamIndex = HOUSES_STARTING_OAMINDEX + (HOUSES_COUNT * HOUSES_COMPONENTS);
    int startX = 24;
    int startY = 24;
    int count = 0;

    // Generate Unique House Configurations

    // guys i am so smart
    
    /* map all possible size 4 choice arrays to some index
    this is basically counting! our base is 4 and we are counting to 256
    (3 * 64) + (3 * 16) + (3 * 4) + (3) = 255
    so we pick 20 different random numbers from 0-255
    then turn those into choices arrays of base 4 digits */

    // I learned Floyd algorithm for this
    // range = 255, size = 20
    // not sure if the bitset is the smartest way to do this but its fun
    unsigned int bitset[HOUSES_POSSIBILITIES / 32];

    for (int i = 0; i < HOUSES_POSSIBILITIES / 32; i++) {
        bitset[i] = 0;
    }

    int houseChoices[HOUSES_COUNT];

    for (int i = 0; i < HOUSES_COUNT; i++) {
        houseChoices[i] = 0;
    }
    
    int houseIndex = 0;
    for (int i = HOUSES_POSSIBILITIES - HOUSES_COUNT; i < HOUSES_POSSIBILITIES; i++) {
        int num = rand() % (i + 1);
        int setItem = num / 32;
        int itemIndex = num % 32;
        if ((bitset[setItem] & (1u << itemIndex))) {
            houseChoices[houseIndex] = i;
        } else {
            houseChoices[houseIndex] = num;
        }
        bitset[houseChoices[houseIndex] / 32] |= (1u << (houseChoices[houseIndex] % 32));
        houseIndex++;
    }

    // Assign Sprite Values
    for (int i = 0; i < HOUSES_COUNT; i++) {
        int currentChoice = houseChoices[i];
        int divisor = HOUSES_POSSIBILITIES;
        for (int j = 0; j < HOUSES_COMPONENTS; j++) {
            Sprite component = houses[i].components[j];
            component.x = startX + (48 * (i % HOUSES_COLUMNS));
            component.y = startY + (48 * (i / HOUSES_COLUMNS));
            component.width = 32;
            component.height = 32;
            component.oamIndex = oamIndex - count;
            count++;

            houses[i].components[j] = component;

            divisor /= 4;
            int componentChoice = currentChoice / divisor;
            currentChoice -= (componentChoice * divisor);

            houses[i].choices[j] = componentChoice;
        }
    }

    correctHouse = rand() % HOUSES_COUNT;
    chooseCorrectHouse();
}

void drawHouses(int palRow) {
    for (int i = 0; i < HOUSES_COUNT; i++) {
        for (int j = 0; j < HOUSES_COMPONENTS; j++) {
            Sprite component = houses[i].components[j];
            
            if (hOff > component.x + component.width || vOff > component.y + component.height) {
                shadowOAM[component.oamIndex].attr0 = ATTR0_HIDE;
            } else {
                shadowOAM[component.oamIndex].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(component.y - vOff) | ATTR0_MOSAIC;
                shadowOAM[component.oamIndex].attr1 = ATTR1_MEDIUM | ATTR1_X(component.x - hOff);
                shadowOAM[component.oamIndex].attr2 = ATTR2_TILEID(houses[i].choices[j] * 4, (j * 4) + 6) | ATTR2_PALROW(palRow);
            }
        }
    }
}

void chooseCorrectHouse(void) {
    oldCorrectHouse = correctHouse;
    correctHouse = rand() % HOUSES_COUNT;
    while (correctHouse == oldCorrectHouse) {
        correctHouse = rand() % HOUSES_COUNT;
    }
}

void drawCorrectHouse(int palRow) {
    int startingOAMIndex = 19;
    for (int i = 0; i < HOUSES_COMPONENTS; i++) {
        shadowOAM[startingOAMIndex - i].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(112 + ((i % 2) * 24)) | ATTR0_MOSAIC;
        shadowOAM[startingOAMIndex - i].attr1 = ATTR1_MEDIUM | ATTR1_X(192 + ((i / 2) * 24));
        shadowOAM[startingOAMIndex - i].attr2 = ATTR2_TILEID(houses[correctHouse].choices[i] * 4, (i * 4) + 6) | ATTR2_PALROW(palRow);
    }
    shadowOAM[CORRECTHOUSESBORDER_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(112) | ATTR0_MOSAIC;
    shadowOAM[CORRECTHOUSESBORDER_OAMINDEX].attr1 = ATTR1_LARGE | ATTR1_X(192);
    shadowOAM[CORRECTHOUSESBORDER_OAMINDEX].attr2 = ATTR2_TILEID(0, 22) | ATTR2_PALROW(palRow);
}