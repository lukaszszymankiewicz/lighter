#include <string.h>

#include "game.h"

int main(
    int   argc,
    char *argv[]
) {
    bool gfx_debug = argc > 1 && strcmp(argv[1], "--GFX_DEBUG") == 0;

    GAME_run(gfx_debug);

    return 0;
}
