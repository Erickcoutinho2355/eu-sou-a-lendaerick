# Eu Sou a Lenda — Jogo Top-Down de Sobrevivência

Jogo top-down de sobrevivência inspirado no livro **Eu Sou a Lenda** (*I Am Legend*), de Richard Matheson.
Você é Robert Neville, aparentemente o último homem vivo: de dia explora a cidade em busca de suprimentos e caça vampiros adormecidos; à noite precisa proteger a casa.

> Projeto acadêmico — UEA/EST. Feito em **Godot 4**.

## Sobre o jogo
- **Dia:** explore, colete comida, madeira, alho e estacas.
- **Noite:** vampiros cercam a casa. Use estacas, alho e barricadas para sobreviver.
- **Sobrevivência:** gerencie fome e saúde (e sanidade, se houver tempo).
- **Objetivo:** sobreviver ao número de noites definido.
- Ben Cortman grita do lado de fora todas as noites, como no livro.

## Controles
| Ação | Tecla |
|---|---|
| Mover | W A S D / setas |
| Interagir / coletar | E |
| Atacar | Espaço / clique |

> Ajuste esta tabela conforme os controles finais.

## Como rodar
1. Instale o [Godot 4](https://godotengine.org/download).
2. Clone o repositório: `git clone <URL-DO-REPOSITORIO>`
3. Abra a pasta no Godot (`Import` → `project.godot`) e aperte **F5**.

## Estrutura do projeto
```
assets/    sprites, tilesets, áudio (todos do itch.io ou autorais)
scenes/    cenas do Godot (.tscn)
scripts/   scripts GDScript (.gd)
docs/      site (GitHub Pages)
```

## Planejamento
O cronograma (diagrama de Gantt / Roadmap) está no **GitHub Projects** deste repositório, com uma issue por tarefa.
Os commits referenciam as issues (ex.: `feat: movimento do jogador (#6)`).

## Créditos
Todos os assets, com autor, link e licença, estão em [CREDITS.md](CREDITS.md).

## Autor
Erick Magalhães Coutinho
