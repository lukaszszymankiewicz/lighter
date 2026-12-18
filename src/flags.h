#ifndef FLAGS_H
#define FLAGS_H

#include <stdbool.h>
#include <stdio.h>

#define MAX_FLAGS 2

typedef enum {
    FLAG_GFX_DEBUG,
    FLAG_COLLISION_DEBUG,
} game_flag_t;

// command line name of each flag, indexed by game_flag_t
static const char *const FLAG_NAMES[MAX_FLAGS] = {
    [FLAG_GFX_DEBUG]       = "--GFX_DEBUG",
    [FLAG_COLLISION_DEBUG] = "--COLLISION_DEBUG",
};

bool GAME_flag(game_flag_t flag);     // defined in game.c

// printf for render logs, silent without --GFX_DEBUG
#define GFX_LOG(...) do { if (GAME_flag(FLAG_GFX_DEBUG)) { printf(__VA_ARGS__); } } while (0)

// printf for collision logs, silent without --COLLISION_DEBUG
#define COLLISION_LOG(...) do { if (GAME_flag(FLAG_COLLISION_DEBUG)) { printf(__VA_ARGS__); } } while (0)

#endif
