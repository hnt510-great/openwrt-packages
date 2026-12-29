CFLAGS += -Wall
OBJS = main.o

all: maccalc

%.o: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -c -o $@ $<

maccalc: $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $(OBJS)

clean:
	rm -f maccalc *.o
