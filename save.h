#ifndef SAVE_H
#define SAVE_H

#include <stdlib.h>

#define GAMEPAK_RAM  ((volatile unsigned char*)0x0E000000)

typedef struct {
    int highScore;
} Save;

#define DEFINE_SAVEDATA(T) \
    typedef struct { \
        char hasData;  \
        T data;  \
    } SaveData_##T; \
    static inline void save_##T##_to_ram(volatile T * t) { \
        GAMEPAK_RAM[0] = 1; \
        char* data = (char*)t; \
        for (size_t i=0; i < sizeof(T); i++) { \
            GAMEPAK_RAM[1+i] = data[i]; \
        } \
    } \
    static inline SaveData_##T load_##T##_from_ram() { \
        SaveData_##T s = {0}; \
        s.hasData = (GAMEPAK_RAM[0] != 255); \
        if (s.hasData) { \
            unsigned char* data_ptr = (unsigned char*)&s.data; \
            for (size_t i=0; i < sizeof(T); i++) { \
                data_ptr[i] = GAMEPAK_RAM[1+i]; \
            } \
        } \
        return s; \
    }

#endif