#ifndef TEXT_H
#define TEXT_H

void drawNumberSprites(int x, int y, int num, int oamIndex, int space);
void drawDialogue(int x, int y, char* c, int width, int size, const unsigned short* map, int index);
void clearDialogue();

int getCharacterPos(char c);

#endif