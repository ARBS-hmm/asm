as main.asm -o main.o
ld -dynamic-linker /lib64/ld-linux-x86-64.so.2 -lc main.o -o main.out
#./main.out
