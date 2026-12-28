# Semana 1 — Lógica combinacional em Verilog

Tradução de circuitos combinacionais conhecidos (Logisim/Nand2Tetris)
para Verilog, com testbenches autoverificáveis exaustivos.

## Módulos

| Módulo | Descrição |
|---|---|
| `full_adder` | Somador de 1 bit |
| `mux2` | Mux 2:1 por equação booleana |
| `decoder2to4` | Decodificador one-hot parametrizado (`N`, padrão 2) |
| `mux_bytes` | Mux genérico parametrizado (`DAT_WIDTH`, `SEL_WIDTH`) |
| `ripple_adder` | Somador ripple parametrizado (`WIDTH`), composto via `generate` |

## Como rodar

Requer Icarus Verilog, Verilator e Yosys.

    make test   # todos os testbenches (exaustivos onde viável)
    make lint   # Verilator -Wall, um módulo por vez

## Notas

- Gabarito e implementação chegam à resposta por caminhos diferentes
  (ex.: decodificador por equações, gabarito por shift).
- Síntese (Yosys, genérica): ripple de 4 bits = 28 células,
  8 bits = 56 — custo linear na largura, 7 portas por full adder.
