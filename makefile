all: assAdd2Ints cAdd2Ints assHelloWorld cHelloWorld c2asm c2asmOptimized assAdd2IntsDebug
	ld lib/asmAdd2Ints.o -o bin/asmAdd2Ints
	gcc lib/cAdd2Ints.o -o bin/cAdd2Ints
	ld lib/asmHelloWorld.o -o bin/asmHelloWorld
	gcc lib/cHelloWorld.o -o bin/cHelloWorld
	ld lib/asmAdd2IntsDebug.o -o bin/asmAdd2IntsDebug
	
assAdd2Ints: src/add2Ints.asm
	nasm -f elf64 -g -F dwarf src/add2Ints.asm -o lib/asmAdd2IntsDebug.o
	
assAdd2IntsDebug: src/add2Ints.asm
	nasm -f elf64 src/add2Ints.asm -o lib/asmAdd2Ints.o
	
assHelloWorld: src/helloWorld.asm
	nasm -f elf64 src/helloWorld.asm -o lib/asmHelloWorld.o
	
cAdd2Ints: src/add2Ints.c
	gcc -c src/add2Ints.c -o lib/cAdd2Ints.o
	
cHelloWorld: src/helloWorld.c
	gcc -c src/helloWorld.c -o lib/cHelloWorld.o
	
c2asm: src/addFunction.c
	gcc -O0 -S -masm=intel src/addFunction.c -o src/addFunction.s
	
c2asmOptimized: src/addFunction.c
	gcc -O2 -S -masm=intel src/addFunction.c -o src/addFunctionOptimized.s
	
clean:
	rm lib/*.o
	rm bin/*
	