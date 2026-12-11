#ifndef UI_H
#define UI_H

#define SCORE_LABEL_OAMINDEX 11
#define GUESS_FEEDBACK_OAMINDEX 5
#define CHARACTER_OAMINDEX 1

void initializeUI(void);
void updateUI(void);
void drawUI(void);
void drawGuessFeedback(int type);
void drawButton(int x, int y);

#endif