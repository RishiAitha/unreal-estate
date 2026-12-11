#ifndef SOUND_H
#define SOUND_H

// Enable Sound at all
#define REG_SOUNDCNT_X (*(volatile u16*)0x04000084)
#define SND_ENABLED 0x0080
// DMG Sound Stuff
#define REG_SOUNDCNT_L (*(volatile u16*)0x04000080)
// Direct Sound Stuff
#define REG_SOUNDCNT_H (*(volatile u16*)0x04000082)

#define SND_ENABLED 0x0080
#define SND_OUTPUT_RATIO_25 0x0000
#define SND_OUTPUT_RATIO_50 0x0001
#define SND_OUTPUT_RATIO_100 0x0002
#define DSA_OUTPUT_RATIO_50 0x0000
#define DSA_OUTPUT_RATIO_100 0x0004
#define DSA_OUTPUT_TO_RIGHT 0x0100
#define DSA_OUTPUT_TO_LEFT 0x0200
#define DSA_OUTPUT_TO_BOTH 0x0300
#define DSA_TIMER0 0x0000
#define DSA_TIMER1 0x0400
#define DSA_FIFO_RESET 0x0800
#define DSB_OUTPUT_RATIO_50 0x0000
#define DSB_OUTPUT_RATIO_100 0x0008
#define DSB_OUTPUT_TO_RIGHT 0x1000
#define DSB_OUTPUT_TO_LEFT 0x2000
#define DSB_OUTPUT_TO_BOTH 0x3000
#define DSB_TIMER0 0x0000
#define DSB_TIMER1 0x4000
#define DSB_FIFO_RESET 0x8000

// FIFO addresses
#define REG_FIFO_A (volatile unsigned int*)0x040000A0
#define REG_FIFO_B (volatile unsigned int*)0x040000A4

#define START_ON_FIFO_EMPTY 0x30000000
#define PROCESSOR_CYCLES_PER_SECOND (16777216)
#define VBLANK_FREQ (59.727)
#define TIMER_INTERVAL(sampling_rate) ((1 << 16) - (PROCESSOR_CYCLES_PER_SECOND / (sampling_rate)))

#endif