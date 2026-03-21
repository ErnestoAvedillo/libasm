MAKE = make

# Compiler for C
CC = gcc
CFLAGS = -Wall -Wextra -Werror -g

C_FILES = $(wildcard *.c)
C_OBJ_FILES = $(C_FILES:.c=.o)
C_EXECUTABLES = $(C_FILES:.c=.out)

ASM_PATH_MANDATORY = mandatory
ASM_FILES_MANDATORY = $(wildcard $(ASM_PATH_MANDATORY)/*.asm)
ASM_OBJ_FILES_MANDATORY = $(ASM_FILES_MANDATORY:$(ASM_PATH_MANDATORY)/%.asm=$(ASM_PATH_MANDATORY)/%.o)

ASM_PATH_BONUS = bonus
ASM_FILES_BONUS = $(wildcard $(ASM_PATH_BONUS)/*.asm)
ASM_OBJ_FILES_BONUS = $(ASM_FILES_BONUS:$(ASM_PATH_BONUS)/%.asm=$(ASM_PATH_BONUS)/%.o)

ASM_OBJ_FILES = $(ASM_OBJ_FILES_MANDATORY) $(ASM_OBJ_FILES_BONUS)

# Evitar que Make elimine los archivos objeto como intermedios
.PRECIOUS: %.o

all: compile_asm $(C_EXECUTABLES)
	@echo "Build completado"

# Regla generica para crear los archivos objeto de C
%.o: %.c
	@echo "Compilando $< con $(CC) $(CFLAGS) para crear $@"
	$(CC) $(CFLAGS) -c $< -o $@

# Regla genérica para crear ejecutables de C desde archivos objeto
%.out: %.o | compile_asm
	@echo "Enlazando $< para crear $@"
	@$(CC) $< $(ASM_OBJ_FILES) -o $@

compile_asm:
	@$(MAKE) -C $(ASM_PATH_MANDATORY) compile
	@$(MAKE) -C $(ASM_PATH_BONUS) compile

# Mostrar archivos encontrados
print:
	@echo "Archivos C encontrados: $(C_FILES)"
	@$(MAKE) -C $(ASM_PATH_MANDATORY) print
	@$(MAKE) -C $(ASM_PATH_BONUS) print

clean:
	@$(MAKE) -C $(ASM_PATH_MANDATORY) clean
	@$(MAKE) -C $(ASM_PATH_BONUS) clean
	@rm -f $(C_EXECUTABLES) $(C_OBJ_FILES)
	@echo "Limpieza completa: archivos objeto y ejecutables de C y ASM eliminados."

.PHONY: all print clean compile_asm