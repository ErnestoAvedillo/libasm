# Guía de Debugging - Assembly Code

## Opción 1: Debugear desde VS Code (Recomendado)

1. **Compila con símbolos de debug:**

   ```bash
   cd ~/Desktop/Libasm/madatory
   make clean && make all
   ```

2. **En VS Code:**
   - Abre el archivo `test.c`
   - Usa la opción **"(gdb) Launch test.out with Assembly Debug"** en el panel Run
   - Se pausará en `main()`
   - Cuando entre en una función assembly (ej: `ft_strlen`), verás el código assembly

3. **Para debugear una función assembly específica:**
   - Usa **"(gdb) Debug Assembly Function"** en el panel Run
   - Se pondrá un breakpoint automático en `ft_strlen` y ejecutará hasta ahí

## Opción 2: Debugear desde terminal

```bash
cd ~/Desktop/Libasm/madatory
gdb -tui test.out
```

### Comandos útiles en gdb:

```
(gdb) break main                    # Breakpoint en main
(gdb) break ft_strlen               # Breakpoint en función assembly
(gdb) run                           # Ejecutar
(gdb) step                          # Un paso (entra en funciones)
(gdb) next                          # Siguiente línea (no entra)
(gdb) continue                      # Continuar ejecución
(gdb) disassemble ft_strlen         # Ver código assembly
(gdb) disassemble /m ft_strlen      # Ver código C y assembly mezclados
(gdb) info registers rdi rsi rax    # Ver registros específicos
(gdb) x/10i $pc                     # Ver 10 instrucciones desde PC
(gdb) si                            # Step instruction (una instrucción)
(gdb) ni                            # Next instruction
(gdb) quit                          # Salir
```

## Opción 3: Ver listings generados

Los archivos `.lst` contienen la dirección de cada instrucción:

```bash
cat ~/Desktop/Libasm/madatory/asm_libf/ft_strlen.lst
```

## Problemas comunes

- **"No debugging symbols found"**: Compila con `make clean && make` para regenerar con `-g`
- **Breakpoint no se detiene en assembly**: Usa nombres de funciones sin `global_`
- **No puedo ver los registros**: En gdb usa `info registers` o en VS Code están en el panel Registers

## Variables de entorno para mejorar debugging

```bash
export CFLAGS="-g -O0 -fno-omit-frame-pointer"
```
