# Compiler for assembly
MASM = nasm
ASFLAGS = -f elf64 -g
# Linker for assembly
LD = ld

# Variables para archivos
ASM_FILES = $(wildcard *.asm)		
ASM_OBJ_FILES = $(ASM_FILES:.asm=.o)
ASM_LST_FILES = $(ASM_FILES:.asm=.lst)
ASM_EXECUTABLES = $(ASM_FILES:.asm=_test.out)

compile: $(ASM_OBJ_FILES)

%.o: %.asm Makefile
	@echo "Compilando archivo ASM: $@"
	$(MASM) $(ASFLAGS) -l $*.lst $< -o $@

# Generar listings para debugging
%.lst: %.asm Makefile
	$(MASM) $(ASFLAGS) -l $@ $< -o /dev/null

# ...existing code...

# Regla genérica para crear ejecutables de assembler desde archivos objeto
%_test.asm: %_test.o $(ASM_OBJ_FILES) Makefile
	@echo "Enlazando $< con $(ASM_OBJ_FILES) para crear $@"
	$(LD) $< $(ASM_OBJ_FILES) -o $@.out

print:
	@echo Ficheros ejecutables generados:
	@echo ejecutables $(ASM_EXECUTABLES)
	@echo Listados generados:
	@echo listados $(ASM_LST_FILES)
	@echo Archivos objeto generados:
	@echo objetos $(ASM_OBJ_FILES)

clean:
	echo "Limpiando archivos objeto y ejecutables de ASM..."
	echo "Archivos ejecutables a eliminar: $(ASM_EXECUTABLES)"	
	echo "Archivos objeto a eliminar: $(ASM_OBJ_FILES)"
	echo "Archivos listados a eliminar: $(ASM_LST_FILES)"
	rm -f $(ASM_EXECUTABLES) $(ASM_OBJ_FILES) $(ASM_LST_FILES)

.PHONY: compile clean