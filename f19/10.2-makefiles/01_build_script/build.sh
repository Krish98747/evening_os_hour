#!/bin/sh

gcc -Wall -Wextra -I. -g -c x.c  # generate x.o
gcc -Wall -Wextra -I. -g -c y.c  # generate y.o
gcc y.o x.o -o bin  # compiles the .o files together
                    # to create the binary
