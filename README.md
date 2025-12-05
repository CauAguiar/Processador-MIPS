# Processador MIPS (Arquitetura de Computadores II)

Projeto em VHDL de um processador monociclo simplificado usado em disciplina de Arquitetura de Computadores II. O código principal está em `arq2/` e inclui o projeto Quartus (`Processador.qpf`) e os arquivos de simulação.

## Visão geral
- Datapath de 5 bits com registrador de programa (PC) que incrementa de 4 em 4 bytes.
- ROM de 64 palavras × 32 bits carregada por `instrucoes.mif` (endereçamento por palavra via `PC(7 downto 2)`).
- Banco de 32 registradores de 5 bits, com inicialização dos registradores 1..7 para valores 1..7.
- ULA com operações do campo `funct` (R-type): ADD, SUB, AND, OR. Sinal `Zero` indica resultado nulo.
- Controle simples por botão de confirmação (gerador de pulso) e habilitação externa de escrita no banco de registradores.
- Displays de 7 segmentos mostram resultado da ULA, código da operação e registradores-fonte da instrução corrente.

## Principais arquivos (pasta `arq2/`)
- `Processador.vhd`: top-level que integra PC, ROM, banco de registradores, ULA, displays e controle de passo.
- `PC.vhd`, `somador.vhd`, `resetar_registrador.vhd`: PC que soma 4 e pode ser resetado (ativo em nível baixo).
- `ROM.vhd` + `instrucoes.mif`: memória de instruções.
- `BancoRegistradores.vhd`: 32×5 bits, escrita síncrona, leitura assíncrona, registrador 0 sempre zero.
- `ULA.vhd`: implementa ADD (`100000`), SUB (`100010`), AND (`110000`), OR (`000011`); gera `Zero`.
- `mux6to4.vhd`: converte `funct` da instrução em um nibble para exibição.
- `Display7Segmentos.vhd`: decodificador para cada um dos quatro displays.
- `tb_Processador.vhd`: testbench com clock de 10 ns, exemplo de pulso em `confirmar` e `habilitaEscrita`.

## Sinais de topo de `Processador`
- Entradas: `clk`, `reset` (ativo baixo), `confirmar` (botão que gera um pulso de clock interno), `habilitaEscrita` (habilita escrita no banco).
- Saídas: `resultadoULA(3 downto 0)`, `sinalZero`, `display1..4` (7 segmentos), `A_valor`, `B_valor` (espelham valores lidos dos registradores A e B).

## Fluxo de dados
1. `PC` → `ROM`: `PC` inicia em 0, incrementa de 4 a cada pulso de `confirmar` (via `Controle`).
2. `ROM` → Banco: instrução R-type fornece `rs`, `rt`, `rd` e `funct`.
3. Banco → `ULA`: valores lidos de `rs` e `rt` alimentam a ULA; resultado retorna ao banco quando `habilitaEscrita='1'`.
4. Exibição: `display1` mostra resultado da ULA, `display2` mostra o `funct` convertido, `display3/4` mostram `rs/rt` da instrução.

## Programa carregado (padrão em `instrucoes.mif`)
Registradores iniciam em `R1=1`, `R2=2`, `R3=3`, `R4=4`, `R5=5`, `R6=6`, `R7=7`.

| Endereço (palavra) | Instrução (funct) | Semântica | Resultado esperado |
| --- | --- | --- | --- |
| 0 | NOP | nenhuma operação | — |
| 1 | ADD `100000` | `R7 ← R1 + R2` | `R7=3` |
| 2 | SUB `100010` | `R4 ← R7 - R3` | `R4=0`, `Zero=1` |
| 3 | OR  `000011` | `R6 ← R4 OR R5` | `R6=5` |
| 4 | AND `110000` | `R4 ← R5 AND R3` | `R4=1` |
| 5..63 | NOP | — | — |

## Como simular
### Quartus + ModelSim (a partir da pasta `arq2/`)
1. Abrir `Processador.qpf` no Quartus.
2. Definir `Processador` como entidade top e compilar (Analysis & Synthesis → Fit → Assembler).
3. Para simular, abrir ModelSim/NativeLink, escolher `tb_Processador` ou `Processador` como top.
4. Dirigir sinais no simulador:
   - Aplicar `reset='0'` por um ciclo para zerar PC e displays, depois retornar a `1`.
   - Manter `habilitaEscrita='1'` para permitir que a ULA grave nos registradores.
   - Pulsar `confirmar` (transições 0→1) para avançar instruções; o módulo `Controle` gera o pulso interno.
   - Observar `resultadoULA`, `sinalZero` e `display1..4` para verificar cada instrução.

### Hardware
- Conectar `clk` ao clock da placa e `reset` a um botão ativo baixo.
- `confirmar` deve ser um botão com borda detectada; filtrar bouncing externamente se necessário.
- `habilitaEscrita` em nível alto fixa permite que o programa atualize registradores; em baixo a memória de registradores fica somente leitura.
