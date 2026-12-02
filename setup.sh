#!/bin/sh
# Fetches the Atmos compiler and pico at fixed commits into deps/, and
# builds the compiler, and the tool that writes a PDF. The result is
# deps/lang/atmos and deps/png2pdf, which ./slides uses. pico is not
# built here: it is the environment of src/main (src/main.cfg), and its
# C is compiled with the program, once, into build/.
#
# Requires git, make, a C compiler, and the SDL2 packages:
#
#   sudo apt-get install libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev \
#       libsdl2-ttf-dev libsdl2-gfx-dev
#
# The tests (tst/run.sh) also require xvfb-run.

set -e
cd "$(dirname "$(realpath "$0")")"

LANG_SHA=cbb94fc7426a1d745440aeeff25b25a13da1b7b1
PICO_SHA=5b0f576ac12ca41666b1f2e38574f2bd0627670c

fetch () {  # <dir> <url> <commit>
    if [ ! -d "deps/$1/.git" ]; then
        mkdir -p "deps/$1"
        git -C "deps/$1" init -q
        git -C "deps/$1" remote add origin "$2"
    fi
    git -C "deps/$1" fetch -q --depth 1 origin "$3"
    git -C "deps/$1" checkout -q FETCH_HEAD
}

fetch lang     https://github.com/ia-atmos/lang     "$LANG_SHA"
fetch env-pico https://github.com/ia-atmos/env-pico "$PICO_SHA"

make -C deps/lang

# the tool that joins the images of the slides in a PDF (./slides --pdf)
cc -O2 tools/png2pdf.c -o deps/png2pdf \
    $(sdl2-config --cflags --libs) -lSDL2_image -lz

echo "ok : deps/lang/atmos, deps/env-pico, deps/png2pdf"
