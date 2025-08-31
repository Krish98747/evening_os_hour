# These are the only 3 lines that you would need to change if you \
wanted to create your own program (set of .c/.h files) and \
distribute the .c files across multiple directories + want inlcude\
directory. You can do as many .c files as you want.\
These are the only 3 lines you gotta modify to make this work!
BINARY=bin
CODEDIRS=. lib  # where the directories that include are code our
INCDIRS=. ./include/ # can be list

CC=gcc
OPT=-O0

# generate files that encode make rules for the .h dependencies. \
\
This is the way that gcc allows us to work with the compiler and \
allow make to run with the compiler. This is saying: \
"When you build the programs, don't only build the programs. ALSO, \
generate dep. s.t. Make will understand." \
So, if I modify one of the \
.h files that a .c file is dep. on, it will ALSO rebuild the .c file. \
\
In short, this is the magic that allows C compiler to work w/ make.
DEPFLAGS=-MP -MD


# automatically add the -I onto each include directory \
This loop says: \
- Create variable 'D' for each itr of loop \
- Itr through all include directroies \
- For each of those D's with those include directories, generate \
  a '-I' and the name of that include directory.\
\
This generates:\
-I. -I./include
CFLAGS=-Wall -Wextra -g $(foreach D,$(INCDIRS),-I$(D)) $(OPT) $(DEPFLAGS)

# for-style iteration (foreach) and regular expression completions (wildcard) \
Recall that in example 02_simple_makefile, we manually listed out \
all of our .c files. This is okay...but we wanna automate as much \
as we can!. \
This generates: \
./x.c ./lib/y.c
CFILES=$(foreach D,$(CODEDIRS),$(wildcard $(D)/*.c))

# regular expression replacement \

# For each .c file in CFILES list, take anything that matches .c and \
convert that into .o. This generates: \
./x.o ./lib/y.o
OBJECTS=$(patsubst %.c,%.o,$(CFILES)) 

# Same thing here but for .d \
- This is how gcc does dependency stuff for .h files
DEPFILES=$(patsubst %.c,%.d,$(CFILES))

all: $(BINARY)

# Exact same as in 02_simple_makefile. \
Rule saying "compile a binary from all objects."
$(BINARY): $(OBJECTS)
	$(CC) -o $@ $^

# only want the .c file dependency here, thus $< instead of $^.
#
%.o:%.c
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -rf $(BINARY) $(OBJECTS) $(DEPFILES)

# shell commands are a set of keystrokes away
distribute: clean
	tar zcvf dist.tgz *

# @ silences the printing of the command
# $(info ...) prints output
diff:
	$(info The status of the repository, and the volume of per-file changes:)
	@git status
	@git diff --stat

# include the dependencies (only skimmed in video)
-include $(DEPFILES)

# add .PHONY so that the non-targetfile - rules work even if a file with the same name exists.
.PHONY: all clean distribute diff
