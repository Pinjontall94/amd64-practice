app: app.o
	gcc -nostartfiles -O0 -g -o $@ $^

app.o: app.s
	nasm -f elf64 -g -o $@ $^

clean:
	rm *.o app

run: app
	./app
