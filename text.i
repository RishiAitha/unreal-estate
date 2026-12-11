# 0 "text.c"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "text.c"
# 1 "text.h" 1



void drawNumberSprites(int x, int y, int num, int oamIndex, int space);
void drawDialogue(int x, int y, char* c, int width, int size, const unsigned short* map, int index);
void clearDialogue();

int getCharacterPos(char c);
# 2 "text.c" 2
# 1 "sprites.h" 1



# 1 "gba.h" 1




typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef signed int s32;
typedef unsigned int u32;
typedef signed long long s64;
typedef unsigned long long u64;
typedef void (*ihp)(void);






extern volatile unsigned short *videoBuffer;
# 44 "gba.h"
int collision(int x1, int y1, int width1, int height1, int x2, int y2, int width2, int height2);


void waitForVBlank();
# 63 "gba.h"
extern unsigned short oldButtons;
extern unsigned short buttons;




typedef volatile struct {
    volatile void* src;
    volatile void* dest;
    unsigned int ctrl;
} DMAChannel;
# 97 "gba.h"
void DMANow(int channel, volatile void *src, volatile void *dest, unsigned int ctrl);
# 5 "sprites.h" 2





typedef struct {
  u16 attr0;
  u16 attr1;
  u16 attr2;
  u16 fill;
} OBJ_ATTR;



extern OBJ_ATTR shadowOAM[128];
# 64 "sprites.h"
void hideSprites();


typedef enum {NONE, LEFT, RIGHT, UP, DOWN} Direction;


typedef struct {
  int x;
  int y;
  int xVel;
  int yVel;
  int width;
  int height;
  int timeUntilNextFrame;
  Direction direction;
  int isAnimating;
  int currentFrame;
  int numFrames;
  u8 oamIndex;
} Sprite;

typedef struct {
  Sprite components[4];
  int choices[4];
} House;
# 100 "sprites.h"
extern Sprite player;
extern House houses[25];
extern Sprite sidebarPanels[3];
extern Sprite timerDisplay[3];
extern Sprite multDisplay[3];
extern Sprite menuButton;
extern Sprite enemies[4];
# 3 "text.c" 2
# 1 "print.h" 1
# 25 "print.h"
# 1 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 1 3 4
# 9 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 3 4
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 1 3 4
# 12 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 1 3 4







# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 1 3 4
# 28 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/_newlib_version.h" 1 3 4
# 29 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/features.h" 2 3 4
# 9 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 2 3 4
# 41 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int8_t;

typedef unsigned char __uint8_t;
# 55 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int16_t;

typedef short unsigned int __uint16_t;
# 77 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int32_t;

typedef long unsigned int __uint32_t;
# 103 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int64_t;

typedef long long unsigned int __uint64_t;
# 134 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef signed char __int_least8_t;

typedef unsigned char __uint_least8_t;
# 160 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef short int __int_least16_t;

typedef short unsigned int __uint_least16_t;
# 182 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long int __int_least32_t;

typedef long unsigned int __uint_least32_t;
# 200 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __int_least64_t;

typedef long long unsigned int __uint_least64_t;
# 214 "/opt/devkitpro/devkitARM/arm-none-eabi/include/machine/_default_types.h" 3 4
typedef long long int __intmax_t;







typedef long long unsigned int __uintmax_t;







typedef int __intptr_t;

typedef unsigned int __uintptr_t;
# 13 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 1 3 4
# 35 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 190 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_intsup.h" 3 4
       
       
       
       
       
       
       
       
# 14 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4
# 1 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 1 3 4
# 20 "/opt/devkitpro/devkitARM/arm-none-eabi/include/sys/_stdint.h" 3 4
typedef __int8_t int8_t ;



typedef __uint8_t uint8_t ;







typedef __int16_t int16_t ;



typedef __uint16_t uint16_t ;







typedef __int32_t int32_t ;



typedef __uint32_t uint32_t ;







typedef __int64_t int64_t ;



typedef __uint64_t uint64_t ;






typedef __intmax_t intmax_t;




typedef __uintmax_t uintmax_t;




typedef __intptr_t intptr_t;




typedef __uintptr_t uintptr_t;
# 15 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 2 3 4






typedef __int_least8_t int_least8_t;
typedef __uint_least8_t uint_least8_t;




typedef __int_least16_t int_least16_t;
typedef __uint_least16_t uint_least16_t;




typedef __int_least32_t int_least32_t;
typedef __uint_least32_t uint_least32_t;




typedef __int_least64_t int_least64_t;
typedef __uint_least64_t uint_least64_t;
# 51 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast8_t;
  typedef unsigned int uint_fast8_t;
# 61 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast16_t;
  typedef unsigned int uint_fast16_t;
# 71 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef int int_fast32_t;
  typedef unsigned int uint_fast32_t;
# 81 "/opt/devkitpro/devkitARM/arm-none-eabi/include/stdint.h" 3 4
  typedef long long int int_fast64_t;
  typedef long long unsigned int uint_fast64_t;
# 12 "/opt/devkitpro/devkitARM/lib/gcc/arm-none-eabi/15.2.0/include/stdint.h" 2 3 4
#pragma GCC diagnostic pop
# 26 "print.h" 2
# 35 "print.h"

# 35 "print.h"
uint8_t mgba_open(void);
void mgba_printf_level(int level, const char* ptr, ...);
void mgba_printf(const char* string, ...);
void mgba_break(void);
void mgba_close(void);
# 4 "text.c" 2
# 1 "mode0.h" 1
# 32 "mode0.h"
typedef struct {
 u16 tileimg[8192];
} CB;



typedef struct {
 u16 tilemap[1024];
} SB;
# 50 "mode0.h"
u8 colorAt(int, int, void*, int);

extern int hOff;
extern int vOff;
# 5 "text.c" 2
# 1 "menu.h" 1
# 22 "menu.h"
extern const unsigned short menuTiles[1552];


extern const unsigned short menuMap[1024];


extern const unsigned short menuPal[256];
# 6 "text.c" 2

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
        shadowOAM[oamIndex + i].attr0 = (0<<13) | (0<<14) | ((y) & 0xFF) | (1<<12);
        shadowOAM[oamIndex + i].attr1 = (0<<14) | ((x + (i * 8)) & 0x1FF);
        shadowOAM[oamIndex + i].attr2 = ((((6) * (32) + (19 + (digits[i])))) & 0x3FF) | (((0) & 0xF) <<12);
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
            ((SB*) 0x6000000)->tilemap[((newY) * (32) + (newX))] = map[((charY) * (32) + (charX))];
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
        ((SB*) 0x6000000)->tilemap[((newY) * (32) + (newX))] = map[((charY) * (32) + (charX))];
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
