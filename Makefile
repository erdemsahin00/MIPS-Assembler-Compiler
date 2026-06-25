# Makefile for the BBM234 MIPS Assembler programming assignment.

CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -O2
TARGET  = assembler
OBJS    = main.o assembler.o binary.o

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

main.o:      main.c      assembler.h
assembler.o: assembler.c assembler.h binary.h
binary.o:    binary.c    binary.h

%.o: %.c
	$(CC) $(CFLAGS) -c $<

# Quick sanity check: build and run on the sample inputs.
run: $(TARGET)
	./$(TARGET) registers.txt instructions.txt program.txt

clean:
	rm -f $(TARGET) *.o
