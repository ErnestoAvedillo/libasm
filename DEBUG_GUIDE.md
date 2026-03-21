# Guía de Debugging - Assembly Code

## ⚠️ Importante: Limitaciones de nasm + gdb

**nasm genera debug info que gdb no lee perfectamente en VS Code**. Por eso:

- ✅ **Breakpoints por función SÍ funcionan**
- ❌ **Ver código fuente .asm en VS Code NO funciona bien**
- ✅ **Ver desensamblado SÍ funciona**

## Opción 1: Debugear desde VS Code (Con breakpoints automáticos)

1. **Compila todo:**

   ```bash
   cd ~/Desktop/Libasm/madatory
   make clean && make all
   ```

2. **En VS Code:**
   - Abre el Run & Debug (Ctrl+Shift+D)
   - Selecciona una configuración:
     - `(gdb) Debug - Break at ft_strlen`
     - `(gdb) Debug - Break at ft_strcpy`
     - `(gdb) Debug - Break at ft_strcmp`
   - Pulsa F5
   - El programa se parará automáticamente en esa función
   - En el panel **Debug Console** verás el desensamblado
   - Usa F10 (Next) para avanzar instrucción por instrucción
   - Mira los **registros** en el panel Registers

## Opción 2: Debugear desde terminal (RECOMENDADO)

```bash
bash ~/Desktop/Libasm/debug_asm.sh
```

Selecciona la función que quieres debugear. Se abre gdb en modo TUI (con interfaz gráfica en terminal).

### Comandos en gdb:

```gdb
(gdb) b ft_strlen              # Breakpoint en función
(gdb) run                      # Ejecutar
(gdb) disassemble              # Ver código assembly
(gdb) si                       # Step instruction (una instrucción)
(gdb) ni                       # Next instruction (sin entrar en subfunciones)
(gdb) info registers rdi rsi   # Ver registros específicos
(gdb) x/10i $pc                # Ver 10 instrucciones desde PC
(gdb) continue                 # Continuar ejecución
(gdb) quit                     # Salir
```

### Layout útil en TUI:

```gdb
(gdb) layout asm               # Ver assembly
(gdb) layout split             # Ver C y assembly juntos
(gdb) layout regs              # Ver registros
(gdb) Ctrl+X Ctrl+A           # Toggle TUI mode
```

## Opción 3: Inspeccionar sin debugear

Ver el código assembly sin debugear:

```bash
# Ver listings generados durante compilación
cat ~/Desktop/Libasm/madatory/asm_libf/ft_strlen.lst

# Ver desensamblado del ejecutable
objdump -d -M intel ~/Desktop/Libasm/madatory/test.out | grep -A 20 "ft_strlen"

# Ver símbolos disponibles
nm ~/Desktop/Libasm/madatory/test.out | grep ft_
```

## Por qué no puedes ver el código .asm en VS Code

nasm genera debug info en formato DWARF pero:

- El mapping de líneas de fuente está corrupto
- gdb no puede asociar direcciones con líneas del `.asm`
- VS Code no puede mostrar breakpoints en el `.asm`

**Solución**: Usa la línea de comandos o inspecciona el desensamblado en gdb.

## Checklist

✅ Funciones ASM están en el ejecutable:

```bash
nm ~/Desktop/Libasm/madatory/test.out | grep ft_strlen
# Debería mostrar: 0000000000001470 T ft_strlen
```

✅ Compilaste con debug info:

```bash
file ~/Desktop/Libasm/madatory/test.out
# Debería mostrar: "with debug_info"
```

✅ Puedes hacer breakpoint en función:

```bash
gdb ~/Desktop/Libasm/madatory/test.out
(gdb) break ft_strlen
# Debería responder: Breakpoint 1 at 0x...
```

Si falla alguno, recompila:

```bash
cd ~/Desktop/Libasm/madatory
make clean && make all
```
