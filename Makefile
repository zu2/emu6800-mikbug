all: emu6800

emu6800.o: emu6800.c 6800.h

CFLAGS += -O2 -Wall -pedantic

6800.o: 6800.c 6800.h
	$(CC) $(CFLAGS) -DWITH_HC11 -c 6800.c

emu6800: 6800.o emu6800.o
	$(CC) $(CFLAGS) -o emu6800 emu6800.o 6800.o

clean:
	rm -f *.o *~ tests/*~ 

install:
	install -c emu6800 /usr/local/bin/

