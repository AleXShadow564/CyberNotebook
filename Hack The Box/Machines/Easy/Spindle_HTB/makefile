COMPILATORE := gcc

FLAG_COMPILAZIONE := -c -fPIC
FLAG_LIBRERIA := -shared

main: shell.c

	${COMPILATORE} $(FLAG_COMPILAZIONE) $<

	$(COMPILATORE) $(FLAG_LIBRERIA) -o shell.so shell.o

clean:

	rm shell.o 
	rm shell.so