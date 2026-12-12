# ncurses needs tinfo, but -static does not load it automatically
systat: systat.c Makefile
	cc -O2 ${CFLAGS} -o systat systat.c -lncurses -ltinfo -lm

static:
	CFLAGS="-static" make systat
	# this builds a 1000k completely static binary
	# to statically link just ncurses and tinfo, 186k:
	# cc -O2 ${CFLAGS} -o systat systat.c -l:libncurses.a -l:libtinfo.a -lm

install: systat
	sudo install systat /usr/local/bin/

clean:
	rm -f systat
