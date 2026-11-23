#include "player.h"
#include "mode0.h"
#include "sprites.h"
#include "gameCollisionMap.h"

#include "print.h"
#include <stdio.h>

Sprite player;

void initializePlayer(void) {
    player.x = PLAYER_STARTINGX;
    player.y = PLYAER_STARTINGY;
    player.xVel = 3;
    player.yVel = 3;
    player.width = 16;
    player.height = 16;
    player.timeUntilNextFrame = 10;
    player.direction = NONE;
    player.isAnimating = 0;
    player.currentFrame = 0;
    player.numFrames = 3;
    player.oamIndex = 1;
}

void updatePlayer(int doMovement) {

    if (doMovement) {
        player.isAnimating = 0;
        player.direction = NONE;

        int leftX = player.x + PLAYER_LMARGIN;
        int rightX = player.x + player.width - PLAYER_RMARGIN - 1;
        int upY = player.y + PLAYER_UMARGIN;
        int downY = player.y + player.height - PLAYER_DMARGIN - 1;
        int centerX = player.x + (player.width / 2);
        int centerY = player.y + (player.height / 2);
        u8 *collisionMap = (u8*) gameCollisionMapBitmap;

        if (BUTTON_HELD(BUTTON_UP)) {
            player.direction = UP;
            player.isAnimating = 1;
            if (((upY - vOff > 0)
                && (colorAt(leftX, upY - player.yVel, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(rightX, upY - player.yVel, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(centerX, upY - player.yVel, collisionMap, COLLISION_MAP_WIDTH)))) {
                player.y -= player.yVel;
            }
        }
        if (BUTTON_HELD(BUTTON_DOWN)) {
            player.direction = DOWN;
            player.isAnimating = 1;
            if (((downY - vOff < SCREENHEIGHT)
                && (colorAt(leftX, downY + player.yVel, collisionMap, COLLISION_MAP_WIDTH)) 
                && (colorAt(rightX, downY + player.yVel, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(centerX, downY + player.yVel, collisionMap, COLLISION_MAP_WIDTH)))) {
                player.y += player.yVel;
            }
        }
        if (BUTTON_HELD(BUTTON_LEFT)) {
            player.direction = LEFT;
            player.isAnimating = 1;
            if (((leftX - hOff > 0)
                && (colorAt(leftX - player.xVel, upY, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(leftX - player.xVel, downY, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(leftX - player.xVel, centerY, collisionMap, COLLISION_MAP_WIDTH)))) {
                player.x -= player.xVel;
            }
        }
        if (BUTTON_HELD(BUTTON_RIGHT)) {
            player.direction = RIGHT;
            player.isAnimating = 1;
            if (((rightX - hOff < SCREENWIDTH)
                && (colorAt(rightX + player.xVel, upY, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(rightX + player.xVel, downY, collisionMap, COLLISION_MAP_WIDTH))
                && (colorAt(rightX + player.xVel, centerY, collisionMap, COLLISION_MAP_WIDTH)))) {
                player.x += player.xVel;
            }
        }

        if ((player.x - hOff) < SCREENWIDTH / 8) {
            if (hOff > 0) {
                hOff -= player.xVel;
            }
        } else if ((rightX - hOff + 1) > ((SCREENWIDTH * 7 / 8) - 48)) {
            if (hOff < 72) {
                hOff += player.xVel;
            }
        }

        if ((player.y - vOff) < SCREENHEIGHT / 8) {
            if (vOff > 0) {
                vOff -= player.yVel;
            }
        } else if ((player.y - vOff) > ((SCREENHEIGHT * 7 / 8) - 16)) {
            if (vOff < 104) {
                vOff += player.yVel;
            }
        }
    }

    if (player.isAnimating) {
        player.timeUntilNextFrame--;
        if (player.timeUntilNextFrame == 0) {
            player.timeUntilNextFrame = 10;
            player.currentFrame = (player.currentFrame + 1) % player.numFrames;
        }
    } else {
        player.currentFrame = 0;
    }
}

void drawPlayer(void) {
    shadowOAM[PLAYER_OAMINDEX].attr0 = ATTR0_4BPP | ATTR0_SQUARE | ATTR0_Y(player.y - vOff);
    shadowOAM[PLAYER_OAMINDEX].attr1 = ATTR1_SMALL | ATTR1_X(player.x - hOff);
    shadowOAM[PLAYER_OAMINDEX].attr2 = ATTR2_TILEID(player.direction * 2, player.currentFrame * 2);
}