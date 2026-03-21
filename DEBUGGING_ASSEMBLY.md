# Guía de Debugging de Assembly en VS Code

## 📋 Requisitos Previos

Asegúrate de que tienes instalados los siguientes paquetes:

```bash
sudo apt-get install gdb
sudo apt-get install gcc
```

Y que tu extensión de **C/C++** de Microsoft esté instalada en VS Code.

## 🚀 Cómo Iniciar el Debugging

### Paso 1: Seleccionar una Configuración de Debug

1. Abre el panel de **Run and Debug** (Ctrl+Shift+D)
2. En la parte superior, selecciona una de estas configuraciones:
   - **(gdb) Debug - Main** - Ejecuta todo sin pausas
   - **(gdb) Debug - Break at ft_strlen** - Para en la función `ft_strlen`
   - **(gdb) Debug - Break at ft_strcpy** - Para en la función `ft_strcpy`
   - **(gdb) Debug - Break at ft_strcmp** - Para en la función `ft_strcmp`
   - **(gdb) Debug - Break at ft_strdup** - Para en la función `ft_strdup`
   - **(gdb) Debug - Break at ft_write** - Para en la función `ft_write`
   - **(gdb) Debug - Break at ft_read** - Para en la función `ft_read`
   - **(gdb) Debug - Entry Point (Assembly View)** - Comienza en el punto de entrada mostrando assembly

### Paso 2: Iniciar el Debugging

Presiona **F5** o haz clic en el botón verde de **Play** para comenzar.

## 🔍 Comandos útiles Durante el Debugging

### Panel de Variables (izquierda)

- **Locals**: Variables locales del scope actual
- **Statics**: Variables estáticas
- **Registers**: Valores de los registros x86-64 (RIP, RSP, RAX, RBX, etc.)

### Panel de Debug (abajo)

Puedes escribir comandos de GDB directamente en la consola de debug:

```
# Ver el contenido de un registro
p $rax               # Ver contenido de RAX
p $rsi               # Ver contenido de RSI
p $rsp               # Ver contenido de RSP

# Ver dirección de memoria
x/10x $rsp           # Ver 10 valores hexadecimales en la pila
x/s $rdi             # Ver una cadena a partir de RDI
x/i $rip             # Ver la instrucción actual

# Ver el stack
info stack           # Mostrar el stack trace
bt                   # Backtrace (similar a info stack)

# Disassembly (si quieres ver assembly)
disas                # Disassembly de la función actual
disas ft_strlen      # Disassembly de una función específica
```

## 🎯 Teclas de Atajo Útiles

| Tecla             | Acción                                                 |
| ----------------- | ------------------------------------------------------ |
| **F5**            | Iniciar/Reanudar debugging                             |
| **F10**           | Ejecutar línea siguiente (Step Over)                   |
| **F11**           | Entrar en función (Step Into)                          |
| **Shift+F11**     | Salir de función (Step Out)                            |
| **Ctrl+K Ctrl+I** | Ver información cuando pasas el cursor sobre variables |
| **Ctrl+Shift+D**  | Abrir panel de Run and Debug                           |

## 💡 Ejemplo de Debugging: ft_strdup

### 1. Configurar un Breakpoint

- Haz clic en el número de línea en `ft_strdup.asm` donde quieras pausar (o usa **Ctrl+Shift+B**)
- Verás un punto rojo pequeño

### 2. Iniciar el Debugger

- Selecciona **(gdb) Debug - Break at ft_strdup**
- Presiona **F5**

### 3. Inspeccionar Registros

Una vez que se pause en `ft_strdup`:

```
# En la consola de GDB, escribe:
p $rdi               # Ver el puntero a la cadena de entrada
p $rsi               # Ver el puntero a la memoria asignada
p $rax               # Ver el resultado actual
```

### 4. Ver la Pila

```
x/10x $rsp           # Ver los primeros 10 valores en la pila
```

### 5. Ejecutar Paso a Paso

- Presiona **F11** para entrar en la siguiente función (como `ft_strlen`)
- Presiona **F10** para saltar sin entrar
- Presiona **Shift+F11** para salir de la función actual

## 🐛 Debugging de Problemas Comunes

### Segmentation Fault

Si el programa da segmentation fault:

1. Usa **(gdb) Debug - Entry Point** para ver dónde exactamente crashea
2. Inspecciona `$rsp` (stack pointer) - ¿está alineado a 16 bytes?
3. Inspecciona `$rdi`, `$rsi`, `$rax` - ¿contienen direcciones válidas?

Ejemplo en la consola de GDB:

```
p/x $rsp             # Ver RSP en hexadecimal
p/x ($rsp % 16)      # Verificar alineación (debería ser 0)
```

### Valores Inesperados

1. Pausar con un breakpoint justo antes de la instrucción problemática
2. Usar **F10** para ejecutar línea por línea
3. Inspeccionar los registros después de cada línea

### Memoria Corrupta

```
# Ver qué hay en una dirección de memoria
x/s 0x7ffffffde000   # Ver cadena en esa dirección
x/10x 0x7ffffffde000 # Ver 10 bytes en esa dirección
```

## 📝 Notas Importantes

- El archivo debe compilarse con `-g` (flags de debug) - ✅ Ya está en tu Makefile
- La tarea `build` se ejecutará automáticamente antes de debuggear
- Si cambias el código assembly, debes presionar **F5** de nuevo (se recompila automáticamente)
- Los breakpoints en assembly funcionan mejor en funciones que en líneas específicas

## 🎓 Recursos Adicionales

- [GDB Cheat Sheet](https://www.sourceware.org/gdb/current/onlinedocs/)
- [x86-64 Assembly Guide](https://github.com/0xAX/asm)
- [VS Code Debugging](https://code.visualstudio.com/docs/editor/debugging)

---

¡Ahora estás listo para debuggear tu código assembly! 🚀
