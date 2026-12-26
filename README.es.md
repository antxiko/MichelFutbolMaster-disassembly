# Michel Fútbol Master - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Michel Fútbol Master** (Dinamic, 1989) para MSX, una cinta de dos caras, con el partido en una y las pruebas en la otra.

- **100 %** del binario explicado: 35.703 bytes de código y 49.722 de datos con nombre; ni un byte sin asignar.
- **52,9 %** de las instrucciones comentadas, 1.606 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El partido y el campeonato: [EL PARTIDO](docs/es/EL-PARTIDO.md). Las cinco pruebas, con lo que hace falta para pasarlas: [SUPER SKILLS](docs/es/SUPER-SKILLS.md).
- El truco FAFULIN FAFULON, los 48 bytes que faltan y el palo que ayuda al ordenador: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/MichelFutbolMaster-disassembly/es/>
(en inglés: <https://antxiko.github.io/MichelFutbolMaster-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `michel_a.tsx` (sha1 `7b194818...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
