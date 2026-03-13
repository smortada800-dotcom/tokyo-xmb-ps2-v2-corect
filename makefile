EE_BIN = tokyo_xmb.elf
EE_OBJS = main.o background.o xmb.o input.o
EE_LIBS = -lgsKit -ldmaKit -lpad -lc

EE_INCS = -I$(GSKIT)/include
EE_LDFLAGS = -L$(GSKIT)/lib -L$(PS2SDK)/ports/lib

EE_CFLAGS = -O2 -G0 -Wall

all: $(EE_BIN)

clean:
	rm -f $(EE_OBJS) $(EE_BIN)

include $(PS2SDK)/samples/Makefile.pref
include $(PS2SDK)/samples/Makefile.eeglobal
