#include <string.h>

#include "game.h"

int main(
    int   argc,
    char *argv[]
) {
    bool flags[MAX_FLAGS] = { false };

    for (int a=1; a<argc; a++) {
        for (int f=0; f<MAX_FLAGS; f++) {
            if (strcmp(argv[a], FLAG_NAMES[f]) == 0) { flags[f] = true; }
        }
    }

    GAME_run(flags);

    return 0;
}
