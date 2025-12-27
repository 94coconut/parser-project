CC = gcc
CFLAGS = -Wall
TARGET = parser_app

all: $(TARGET)

$(TARGET): main.o parser.o
    $(CC) $(CFLAGS) -o $@ $^

main.o: main.c parser.h
    $(CC) $(CFLAGS) -c main.c

parser.o: parser.c parser.h
    $(CC) $(CFLAGS) -c parser.c

clean:
    rm -f $(TARGET) *.o *.a *.so core
