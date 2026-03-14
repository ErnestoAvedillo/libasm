#!/bin/bash
# Script para debugear assembly con gdb interactivo

cd /home/eavedill/Desktop/Libasm/madatory

# Compilar primero
echo "Compilando..."
make clean && make all

if [ ! -f "test.out" ]; then
    echo "Error: test.out no se compiló"
    exit 1
fi

# Crear archivo de comandos para gdb
cat > /tmp/gdb_commands.txt << 'EOF'
set disassembly-flavor intel
break ft_strlen
commands 1
silent
info registers rdi rax
disassemble /m ft_strlen
end
run
EOF

echo ""
echo "========================================="
echo "Abriendo gdb con breakpoint en ft_strlen"
echo "========================================="
echo ""
echo "Comandos útiles:"
echo "  si         - Step instruction (una instrucción)"
echo "  ni         - Next instruction"
echo "  c          - Continue"
echo "  info reg   - Ver registros"
echo "  x/10i \$pc  - Ver próximas 10 instrucciones"
echo "  disass     - Disassembly de función actual"
echo ""

gdb -tui ./test.out -x /tmp/gdb_commands.txt
