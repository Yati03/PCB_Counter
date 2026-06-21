RTDS_GEN_DIR=c:\users\admin\documents\ccg
RTDS_CLASSES_DIR=c:\users\admin\documents
RTDS_TEMPLATES_DIR=c:\pragmadev\studio\share\ccg\windows

RTDS_CC=mingw32-g++
RTDS_LNK=$(RTDS_CC)
RTDS_CC_INCLUDES=-I"." -I"${RTDS_TEMPLATES_DIR}" -I"${RTDS_HOME}\share\ccg\trace\formattrace" -I"${RTDS_HOME}\share\ccg\common" -I"${RTDS_HOME}\share\ccg\trace\commandinterpreter" -I"$(RTDS_CLASSES_DIR)"
RTDS_CC_OPTIONS=-DRTDS_FORMAT_TRACE -I"." -I"${RTDS_TEMPLATES_DIR}" -I"${RTDS_HOME}\share\ccg\trace\formattrace" -I"${RTDS_HOME}\share\ccg\common" -g -DRTDS_SIMULATOR -DRTDS_CMD_INTERPRETER -I"${RTDS_HOME}\share\ccg\trace\commandinterpreter" -I"$(RTDS_CLASSES_DIR)" -DRTDS_SOCKET_IP_ADDRESS=192.168.0.38 -DRTDS_SOCKET_PORT=49250 -Wno-write-strings
RTDS_LNK_OPTIONS=

RTDS_RM=cmd /c del

RTDS_OBJECTS = \
	RTDS_encdecMsgData.o \
	RTDS_Start.o \
	RTDS_Env.o \
	pCounter.o \
	RTDS_OS.o \
	RTDS_TCP_Client.o \
	RTDS_CmdInterpreter.o \
	RTDS_FormatTrace.o


RTDS_ADDL_OBJECTS = \
	C:/PragmaDev/Studio/share/3rdparty/MinGW/lib/libws2_32.a

RTDS_EXT_OBJECTS =

RTDS_TARGET_BASE_NAME=sCounter
RTDS_TARGET_EXTENSION=.exe

all: $(RTDS_TARGET_BASE_NAME)$(RTDS_TARGET_EXTENSION)

$(RTDS_TARGET_BASE_NAME)$(RTDS_TARGET_EXTENSION): $(RTDS_OBJECTS) $(RTDS_ADDL_OBJECTS) $(RTDS_EXT_OBJECTS)
	$(RTDS_LNK) $(RTDS_LNK_OPTIONS) -o "$@" $(RTDS_OBJECTS) $(RTDS_ADDL_OBJECTS) $(RTDS_EXT_OBJECTS)

RTDS_encdecMsgData.o: $(RTDS_GEN_DIR)\RTDS_encdecMsgData.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_Start.o: $(RTDS_GEN_DIR)\RTDS_Start.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_Env.o: $(RTDS_TEMPLATES_DIR)\RTDS_Env.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

pCounter.o: $(RTDS_GEN_DIR)\pCounter.c $(RTDS_GEN_DIR)\pCounter.h $(RTDS_GEN_DIR)\RTDS_messages.h $(RTDS_GEN_DIR)\RTDS_gen.h $(RTDS_GEN_DIR)\bCounter.h $(RTDS_GEN_DIR)\sCounter.h
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_OS.o: $(RTDS_TEMPLATES_DIR)\RTDS_OS.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_TCP_Client.o: $(RTDS_TEMPLATES_DIR)\RTDS_TCP_Client.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_CmdInterpreter.o: $(RTDS_HOME)\share\ccg\trace\commandinterpreter\RTDS_CmdInterpreter.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_FormatTrace.o: $(RTDS_HOME)\share\ccg\trace\formattrace\RTDS_FormatTrace.c
	$(RTDS_CC) $(RTDS_CC_OPTIONS) -c -o "$@" "$<"

RTDS_clean:
	$(RTDS_RM) $(RTDS_TARGET_BASE_NAME)$(RTDS_TARGET_EXTENSION)
	$(RTDS_RM) "RTDS_encdecMsgData.o"
	$(RTDS_RM) "RTDS_Start.o"
	$(RTDS_RM) "RTDS_Env.o"
	$(RTDS_RM) "pCounter.o"
	$(RTDS_RM) "RTDS_OS.o"
	$(RTDS_RM) "RTDS_TCP_Client.o"
	$(RTDS_RM) "RTDS_CmdInterpreter.o"
	$(RTDS_RM) "RTDS_FormatTrace.o"

RTDS_mrproper: RTDS_clean
	$(RTDS_RM) "RTDS_encdecMsgData.c"
	$(RTDS_RM) "RTDS_messages.h"
	$(RTDS_RM) "RTDS_gen.h"
	$(RTDS_RM) "pCounter.h"
	$(RTDS_RM) "RTDS_Start.c"
	$(RTDS_RM) "bCounter.h"
	$(RTDS_RM) "pCounter.c"
	$(RTDS_RM) "sCounter.h"
	$(RTDS_RM) RTDS_gen.ini
	$(RTDS_RM) Makefile
