SRC=$(wildcard *.s)
OBJ=$(patsubst %.s, %.o, $(SRC))
app: $(OBJ)
	gcc -nostartfiles -O0 -g -o $@ $^

%.o: %.s
	nasm -f elf64 -g -o $@ $^

clean:
	rm *.o app

run: app
	./app
