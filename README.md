# Semana 1 — esqueleto (opcional)

Boilerplate pronto para a sessão de segunda 28/12, 9h–12h, seguindo a folha do dia 1.
Nada aqui resolve os circuitos: os módulos são placeholders (saída zero) e os
gabaritos dos testbenches estão marcados TODO. O fluxo já compila e os
testbenches já falham — vermelho primeiro, você deixa verde.

- `make test` — compila e roda os três testbenches (Icarus Verilog), VCDs em `build/`
- `make full_adder` (ou `mux2`, `decoder2to4`) — um de cada vez
- `make lint` — Verilator nos três módulos
- GTKWave: `gtkwave build/full_adder.vcd`

Ordem da folha: somador → mux → decodificador. Se você já tem sua própria
estrutura de pastas, ignore este esqueleto sem culpa — ele é só para não
gastar a primeira manhã com Makefile.

> **v2 (27/12 à tarde):** corrige um falso verde da v1 — nela, stub em zero e gabarito TODO em zero se anulavam e o `make test` dava PASS sem nada implementado. Agora o gabarito não preenchido é `x`, então os três testbenches falham de verdade até você escrever o esperado e implementar o circuito.
>
> **v3 (28/12 de manhã):** corrige o `make lint` — a v2 passava os três módulos juntos ao Verilator sem `--top-module`, o que gera aviso MULTITOP (fatal por padrão) mesmo com os circuitos corretos. Agora o lint roda um módulo por vez. Antes de implementar, ele ainda vai reclamar de entradas não usadas nos placeholders; isso some quando você implementar.
