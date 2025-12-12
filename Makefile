#!/usr/bin/env make
#
# jdg-copy-from: IOCCC 2006 winning entry - sloane

# Common C compiler warnings to silence
#
CSILENCE= -Wno-error -Wno-implicit-function-declaration -Wno-implicit-int \
	  -Wno-pedantic -Wno-return-type -Wno-shift-op-parentheses -Wno-unsequenced \
	  -Wno-deprecated-non-prototype -Wno-main -Wno-unused-parameter \
	  -Wno-parentheses -Wno-sequence-point

CUNKNOWN= -Wno-unknown-warning-option

CWARN= -Wall -Wextra ${CSILENCE} ${CUNKNOWN}

CSTD= -std=gnu99

ARCH=

OPT= -O3

CDEFINE=
CFLAGS= ${CSTD} ${CWARN} ${ARCH} ${CDEFINE} ${CINCLUDE} ${OPT}

# Libraries needed to build
#
LDFLAGS= -lm

# C compiler to use
#
CC= cc

# Specific add-ons or replacements for gcc only
#
ifeq "$(findstring $(GCC),${CC})" "$(GCC)"
#
#CSILENCE+=
#
#CWARN+=
#
endif

#ENTRY= donut
ENTRY= donut2

PROG= ${ENTRY}
#
OBJ= ${PROG}.o
DATA=
TARGET= ${PROG}
#
ALT_OBJ= ${PROG}.alt.o
ALT_TARGET= ${PROG}.alt


#################
# build the entry
#################
#
all: data ${TARGET}
	@${TRUE}

.PHONY: all alt data everything clean clobber

${PROG}: ${PROG}.c
	${CC} ${CFLAGS} $< -o $@ ${LDFLAGS}

# alternative executable
#
alt: data ${ALT_TARGET}
	@${TRUE}

# Variable to control amount of time to sleep between writes for alternate code.
#
SLEEP= 75000
${PROG}.alt: ${PROG}.alt.c
	${CC} ${CFLAGS} $< -o $@ ${LDFLAGS}

# data files
#
data: ${DATA}
	@${TRUE}

# both all and alt
#
everything: all alt
	@${TRUE}


###############
# utility rules
###############
#
clean:
	${RM} -f ${OBJ} ${ALT_OBJ}

clobber: clean
	${RM} -f ${TARGET} ${ALT_TARGET}
	${RM} -rf *.dSYM


#-eof

