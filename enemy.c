#include <stdlib.h>
#include "enemy.h"
#include "sprites.h"
#include "mode0.h"
#include "player.h"
#include "gba.h"
#include "state.h"
#include "print.h"

Sprite enemies[ENEMY_COUNT];

void initializeEnemies(int count) {
    for (int i = 0; i < count; i++) {
        if (i % 2 == 0) { // horizontal
            int left = rand() % 2;
            enemies[i].direction = left ? LEFT : RIGHT;
            enemies[i].x = left ? (256) : (-16);
            enemies[i].y = 4 + (48 * (rand() % 6));
            enemies[i].xVel = left ? -1 : 1;
            enemies[i].yVel = 0;
        } else { // vertical
            int up = rand() % 2;
            enemies[i].direction = up ? UP : DOWN;
            enemies[i].x = 4 + (48 * (rand() % 6));
            enemies[i].y = up ? (256) : (-16);
            enemies[i].xVel = 0;
            enemies[i].yVel = up ? -1 : 1;
        }
        
        enemies[i].width = 16;
        enemies[i].height = 16;
        enemies[i].timeUntilNextFrame = 0;
        enemies[i].isAnimating = 0;
        enemies[i].currentFrame = 0;
        enemies[i].numFrames = 1;
        enemies[i].oamIndex = 1 + i;
    }
}

void updateEnemies(int count) {
    for (int i = 0; i < count; i++) {
        Sprite curr = enemies[i];

        int playerLeftX = player.x + PLAYER_LMARGIN;
        int playerRightX = player.x + player.width - PLAYER_RMARGIN - 1;
        int playerUpY = player.y + PLAYER_UMARGIN;
        int playerDownY = player.y + player.height - PLAYER_DMARGIN - 1;

        int currLeftX = curr.x + PLAYER_LMARGIN;
        int currRightX = curr.x + curr.width - PLAYER_RMARGIN - 1;
        int currUpY = curr.y + PLAYER_UMARGIN;
        int currDownY = curr.y + curr.height - PLAYER_DMARGIN - 1;

        int collided = collision(playerLeftX, playerUpY, playerRightX - playerLeftX, playerDownY - playerUpY, currLeftX, currUpY, currRightX - currLeftX, currDownY - currUpY);
        
        if ((collided || curr.x < -16) && curr.direction == LEFT) {
            enemies[i].direction = RIGHT;
            enemies[i].x = (-16);
            int oldY = enemies[i].y;
            enemies[i].y = 4 + (48 * (rand() % 6));
            while (enemies[i].y == oldY) {
                enemies[i].y = 4 + (48 * (rand() % 6));
            }
            enemies[i].xVel = 1;
            enemies[i].yVel = 0;
        } else if ((collided || curr.x > 256) && curr.direction == RIGHT) {
            enemies[i].direction = LEFT;
            enemies[i].x = (256);
            int oldY = enemies[i].y;
            enemies[i].y = 4 + (48 * (rand() % 6));
            while (enemies[i].y == oldY) {
                enemies[i].y = 4 + (48 * (rand() % 6));
            }
            enemies[i].xVel = -1;
            enemies[i].yVel = 0;
        } else if ((collided || curr.y < -16) && curr.direction == UP) {
            enemies[i].direction = DOWN;
            int oldX = enemies[i].x;
            enemies[i].x = 4 + (48 * (rand() % 6));
            while (enemies[i].x == oldX) {
                enemies[i].x = 4 + (48 * (rand() % 6));
            }
            enemies[i].y = (-16);
            enemies[i].xVel = 0;
            enemies[i].yVel = 1;
        } else if ((collided || curr.y > 256) && curr.direction == DOWN) {
            enemies[i].direction = UP;
            int oldX = enemies[i].x;
            enemies[i].x = 4 + (48 * (rand() % 6));
            while (enemies[i].x == oldX) {
                enemies[i].x = 4 + (48 * (rand() % 6));
            }
            enemies[i].y = (256);
            enemies[i].xVel = 0;
            enemies[i].yVel = -1;
        }

        if (!shield && immunityActive == 0 && collided) {
            playSFX(1);
            immunityActive = 1;
            immunityColor = 1;
            multiplier -= 25;
            if (jeapordy) {
                multiplier -= 10;
            }
            immunityDelay = 1 * SECOND_FRAMES;
        }

        enemies[i].x += enemies[i].xVel;
        enemies[i].y += enemies[i].yVel;
    }
}

void drawEnemies(int count) {
    for (int i = 0; i < count; i++) {
        int screenX = enemies[i].x - hOff;
        int screenY = enemies[i].y - vOff;

        if (screenX + enemies[i].width <= 0 || screenX >= SCREENWIDTH || screenY + enemies[i].height <= 0 || screenY >= SCREENHEIGHT) {
            shadowOAM[ENEMIES_OAMINDEX + i].attr0 = ATTR0_HIDE;
            continue;
        }

        shadowOAM[ENEMIES_OAMINDEX + i].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(enemies[i].y - vOff) | ATTR0_MOSAIC;
        shadowOAM[ENEMIES_OAMINDEX + i].attr1 = ATTR1_SMALL | ATTR1_X(enemies[i].x - hOff);
        shadowOAM[ENEMIES_OAMINDEX + i].attr2 = ATTR2_TILEID(16 + (2 * (enemies[i].direction - 1)), 0) | ATTR2_PALROW(5);
    }
}