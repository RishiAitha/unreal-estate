#ifndef HOUSES_H
#define HOUSES_H

#define HOUSES_STARTING_OAMINDEX 27
#define CORRECTHOUSESBORDER_OAMINDEX 15
#define HOUSES_ROWS 5
#define HOUSES_COLUMNS 5
#define HOUSES_COMPONENTS 4
#define HOUSES_POSSIBILITIES 256

extern int correctHouse;

void initializeHouses(void);

void drawHouses(int palRow);

void chooseCorrectHouse(void);
void drawCorrectHouse(int palRow);

#endif