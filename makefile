all: assAdd2Ints cAdd2Ints assHelloWorld cHelloWorld c2asm c2asmOptimized assAdd2IntsDebug cAdd2IntsDebug
	ld lib/asmAdd2Ints.o -o bin/asmAdd2Ints
	ld lib/asmAdd2IntsDebug.o -o bin/asmAdd2IntsDebug
	ld lib/asmHelloWorld.o -o bin/asmHelloWorld
	
	gcc lib/cAdd2Ints.o -o bin/cAdd2Ints
	gcc lib/cAdd2IntsDebug.o -o bin/cAdd2IntsDebug
	gcc lib/cHelloWorld.o -o bin/cHelloWorld
	
	
assAdd2Ints: src/add2Ints.asm
	nasm -f elf64 src/add2Ints.asm -o lib/asmAdd2Ints.o

assAdd2IntsDebug: src/add2Ints.asm
	nasm -f elf64 -g -F dwarf src/add2Ints.asm -o lib/asmAdd2IntsDebug.o
	
assHelloWorld: src/helloWorld.asm
	nasm -f elf64 src/helloWorld.asm -o lib/asmHelloWorld.o
	
cAdd2Ints: src/add2Ints.c
	gcc -c src/add2Ints.c -o lib/cAdd2Ints.o
	
cAdd2IntsDebug: src/add2Ints.c
	gcc -c -O0 -g src/add2Ints.c -o lib/cAdd2IntsDebug.o
	
cHelloWorld: src/helloWorld.c
	gcc -c src/helloWorld.c -o lib/cHelloWorld.o
	
c2asm: src/addFunction.c
	gcc -O0 -S -masm=intel src/addFunction.c -o src/addFunction.s
	
c2asmOptimized: src/addFunction.c
	gcc -O2 -S -masm=intel src/addFunction.c -o src/addFunctionOptimized.s
	
clean:
	rm lib/*.o
	rm bin/*
	