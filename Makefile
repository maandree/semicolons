.POSIX:

CONFIGFILE = config.mk
include $(CONFIGFILE)

OBJ =\
	semicolons.o

HDR =\
	arg.h


ALL_CPPFLAGS = $(CPPFLAGS) $(FUZZED_CPPFLAGS)
ALL_CFLAGS   = $(CFLAGS)   $(FUZZED_CFLAGS)
ALL_LDFLAGS  = $(LDFLAGS)  $(FUZZED_LDFLAGS)


all: semicolons
$(OBJ): $(HDR)

.c.o:
	$(CC) -c -o $@ $< $(ALL_CFLAGS) $(GOV_CFLAGS) $(ALL_CPPFLAGS) $(GOV_CPPFLAGS)

semicolons: $(OBJ)
	$(CC) -o $@ $(OBJ) $(ALL_LDFLAGS) $(COV_LDFLAGS)

install: semicolons
	mkdir -p -- "$(DESTDIR)$(PREFIX)/bin"
	mkdir -p -- "$(DESTDIR)$(MANPREFIX)/man1/"
	cp -- semicolons "$(DESTDIR)$(PREFIX)/bin/"
	cp -- semicolons.1 "$(DESTDIR)$(MANPREFIX)/man1/"

uninstall:
	-rm -f -- "$(DESTDIR)$(PREFIX)/bin/semicolons"
	-rm -f -- "$(DESTDIR)$(MANPREFIX)/man1/semicolons.1"

clean:
	-rm -f -- *.o *.a *.lo *.su *.so *.so.* *.gch
	-rm -f -- *.gcov *.gcno *.gcda *.t *.to *.f *.fo
	-rm -f -- semicolons

.SUFFIXES:
.SUFFIXES: .o .c

.PHONY: all install uninstall clean
