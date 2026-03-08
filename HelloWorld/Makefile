CC = nasm
CFLAGS = -f elf64
LD = ld

# Variables para archivos
ASM_FILES = $(wildcard *.asm)		
OBJ_FILES = $(ASM_FILES:.asm=.o)
EXECUTABLES = $(ASM_FILES:.asm=)

all: hello



hello: hello.o
	$(LD) -o hello hello.o
	chmod +x hello
	./hello
hello.o: hello.asm Makefile
	$(CC) $(CFLAGS) hello.asm

# Regla genérica para crear archivos objeto
%.o: %.asm Makefile
	$(CC) $(CFLAGS) $<

# Regla genérica para crear ejecutables desde archivos objeto
%: %.o
	$(LD) $< -o $@

# Compilar todos los archivos asm encontrados
all-asm: $(EXECUTABLES)

# Mostrar archivos encontrados
show-files:
	@echo "Archivos ASM encontrados: $(ASM_FILES)"
	@echo "Archivos objeto que se generarían: $(OBJ_FILES)"
	@echo "Ejecutables que se generarían: $(EXECUTABLES)"

clean:
	rm -f $(EXECUTABLES) $(OBJ_FILES)