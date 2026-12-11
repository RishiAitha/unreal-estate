#ifndef UI_H
#define UI_H

#define SCORE_LABEL_OAMINDEX 15
#define GUESS_FEEDBACK_OAMINDEX 9
#define CHARACTER_OAMINDEX 5

void initializeUI(void);
void updateUI(void);
void drawUI(void);
void drawGuessFeedback(int type);
void drawButton(int x, int y);

#endif