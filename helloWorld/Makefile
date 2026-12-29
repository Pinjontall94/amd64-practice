app: app.o
	ld -g -o $@ $^

app.o: app.s
	nasm -f elf64 -g -o $@ $^

run: app
	@./app

clean:
	rm *.o app
