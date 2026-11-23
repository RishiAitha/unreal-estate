#ifndef PLAYER_H
#define PLAYER_H

#define PLAYER_OAMINDEX 1
#define PLAYER_LMARGIN 2
#define PLAYER_RMARGIN 2
#define PLAYER_UMARGIN 2
#define PLAYER_DMARGIN 2

#define PLAYER_STARTINGX 124
#define PLYAER_STARTINGY 100

#define PLAYER_FRAMEDELAY 1

void initializePlayer(void);
void updatePlayer(int);
void drawPlayer(void);

#endif