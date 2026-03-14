MAKE = make

# Compiler for C
CC = gcc
CFLAGS = -Wall -Wextra -Werror -g

C_FILES = $(wildcard *.c)
C_OBJ_FILES = $(C_FILES:.c=.o)
C_EXECUTABLES = $(C_FILES:.c=.out)

ASM_PATH = asm_libf
ASM_FILES = $(wildcard $(ASM_PATH)/*.asm)
ASM_OBJ_FILES = $(ASM_FILES:$(ASM_PATH)/%.asm=$(ASM_PATH)/%.o)

# Evitar que Make elimine los archivos objeto como intermedios
.PRECIOUS: %.o

all: compile_asm Makefile $(C_EXECUTABLES) 

# Regla generica para crear los archivos objeto de C
%.o: %.c
	@echo "Compilando $< con $(CC) $(CFLAGS) para crear $@"
	$(CC) $(CFLAGS) -c $< -o $@

# Regla genérica para crear ejecutables de C desde archivos objeto
%.out: %.o $(ASM_OBJ_FILES)
	@echo "Enlazando $< para crear $@"
	@$(CC) $< $(ASM_OBJ_FILES) -o $@

compile_asm:
	@$(MAKE) -C asm_libf compile

# Mostrar archivos encontrados
show-files:
	@echo "Archivos C encontrados: $(C_FILES)"
	@echo "Archivos ASM encontrados: $(ASM_FILES)"
	@echo "Archivos objeto de c que se generarán: $(C_OBJ_FILES)"
	@echo "Archivos objeto de asm que se generarán: $(ASM_OBJ_FILES)"
	@echo "Ejecutables de C que se generarán: $(C_EXECUTABLES)"
	@echo "Ejecutables de ASM que se generarán: $(ASM_EXECUTABLES)"

clean:
	@$(MAKE) -C asm_libf clean
	@rm -f $(C_EXECUTABLES) $(C_OBJ_FILES) $(ASM_OBJ_FILES) $(ASM_EXECUTABLES)
	@echo "Limpieza completa: archivos objeto y ejecutables de C y ASM eliminados."

.PHONY: all show-files clean compile_asm