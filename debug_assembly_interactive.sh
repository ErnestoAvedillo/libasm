#!/bin/bash

# Script de debugging interactivo para assembly
# Uso: ./debug_assembly.sh [función] [tipo_debug]

WORKSPACE="/home/eavedill/Desktop/Libasm"
BUILD_DIR="$WORKSPACE/madatory"
EXECUTABLE="$BUILD_DIR/test.out"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funciones disponibles
FUNCTIONS=("ft_strlen" "ft_strcpy" "ft_strcmp" "ft_write" "ft_read" "ft_strdup")

print_menu() {
    echo -e "${BLUE}=== Debugging Assembly - Selecciona una función ===${NC}\n"
    for i in "${!FUNCTIONS[@]}"; do
        echo "  $((i+1)). ${FUNCTIONS[$i]}"
    done
    echo -e "  0. Ejecutar sin breakpoint (Entry Point)"
    echo -e "\n${YELLOW}Ingresa el número de la función:${NC} "
}

compile_project() {
    echo -e "${BLUE}Compilando proyecto...${NC}"
    cd "$BUILD_DIR"
    make clean all
    if [ $? -ne 0 ]; then
        echo -e "${RED}Error durante la compilación${NC}"
        exit 1
    fi
    echo -e "${GREEN}Compilación exitosa${NC}\n"
}

debug_function() {
    local func_name=$1
    
    echo -e "${BLUE}Iniciando GDB con breakpoint en $func_name${NC}\n"
    
    gdb -ex "set disassembly-flavor intel" \
        -ex "break $func_name" \
        -ex "run" \
        -ex "info registers" \
        "$EXECUTABLE"
}

debug_entry_point() {
    echo -e "${BLUE}Iniciando GDB en Entry Point con Assembly View${NC}\n"
    
    gdb -ex "set disassembly-flavor intel" \
        -ex "disassemble-next-line on" \
        -ex "break main" \
        -ex "run" \
        "$EXECUTABLE"
}

# Main
if [ ! -f "$EXECUTABLE" ]; then
    echo -e "${YELLOW}Ejecutable no encontrado. Compilando...${NC}"
    compile_project
fi

if [ $# -eq 0 ]; then
    print_menu
    read -r choice
else
    choice=$1
fi

case $choice in
    0)
        debug_entry_point
        ;;
    1)
        compile_project
        debug_function "${FUNCTIONS[0]}"
        ;;
    2)
        compile_project
        debug_function "${FUNCTIONS[1]}"
        ;;
    3)
        compile_project
        debug_function "${FUNCTIONS[2]}"
        ;;
    4)
        compile_project
        debug_function "${FUNCTIONS[3]}"
        ;;
    5)
        compile_project
        debug_function "${FUNCTIONS[4]}"
        ;;
    6)
        compile_project
        debug_function "${FUNCTIONS[5]}"
        ;;
    *)
        echo -e "${RED}Opción inválida${NC}"
        exit 1
        ;;
esac
