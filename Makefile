.PHONY: all
all: exit helloWorld bottlesOfBeer

exit:
	make -C exit/

helloWorld:
	make -C helloWorld/

bottlesOfBeer:
	make -C bottlesOfBeer/

.PHONY: run
run: exit helloWorld bottlesOfBeer
	make -C exit/ run 
	make -C helloWorld/ run
	make -C bottlesOfBeer/ run

.PHONY: clean 
clean:
	make -C exit/ clean 
	make -C helloWorld/ clean
	make -C bottlesOfBeer/ clean
