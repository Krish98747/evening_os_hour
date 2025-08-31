# This makefile has an issue: it cannot understand C/C++ \
(language specific) dependencies. One may think we can add .h to \
our rule to build all objects but Make doesn't allow that!

CC=gcc
INCDIRS=-I.
OPT=-O0
CFLAGS=-Wall -Wextra -g $(INCDIRS) $(OPT)

CFILES=x.c y.c
OBJECTS=x.o y.o

# final binary that we wanna execute
BINARY=bin

# Every line below this is a build rule.
# Every rule as ':' delimited target that's gonna be build.
# Ex: 'all' is the target and will be built with the 'BINARY'
# dependnecy.

# It's convention that Makefiles include an "all" rule so
# that we can type in "make all" and build everything in the
# system.
# 
# Same thing with the "clean" rule.
all: $(BINARY)

# The colon line is saying the binary DEPENDS on all the .o \
being properly generated. \
It's saying "for this rule (command) to execute, I require \
all .o files to be properly created within the system. \
\
If you wanna build BINARY, all OBJECTS had to be created
$(BINARY): $(OBJECTS)
	$(CC) -o $@ $^

# regular expression where % is a wildcard \
This is the rule to build all the objects. \
\
Saying "if you wanna build any .o, it depends on the same \
.c \
This is a generic rule that applies to EVERY .c file that \
will generate a .o file. \
\
@ copies and pastes the target there. \
^ takes the target's dependencies (RHS) and pastes them there. \
\
Notice how we're running this rule multiple times, once for each \
.o file it's asked to generate. This is because we're separately \
listing our .o files in the $(BINARY)... rule.
%.o:%.c
	$(CC) $(CFLAGS) -c -o $@ $^

# remove all build artifacts (binaries and .o files)
clean:
	rm -rf $(BINARY) $(OBJECTS)
