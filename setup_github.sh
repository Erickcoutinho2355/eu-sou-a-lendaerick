#!/usr/bin/env bash
# Cria o Project (Roadmap/Gantt) e todas as issues com datas.
# Requisitos: GitHub CLI (gh) e jq.
# Antes: gh auth login  e  gh auth refresh -s project
# Rode DENTRO da pasta do repositório já criado.
set -e

OWNER="@me"
REPO_FULL=$(gh repo view --json nameWithOwner -q .nameWithOwner)
TITLE="Eu Sou a Lenda - Cronograma"

PNUM=$(gh project create --owner "$OWNER" --title "$TITLE" --format json | jq -r .number)
PID=$(gh project view "$PNUM" --owner "$OWNER" --format json | jq -r .id)
gh project link "$PNUM" --owner "$OWNER" --repo "$REPO_FULL"
gh project field-create "$PNUM" --owner "$OWNER" --name "Start date" --data-type DATE
gh project field-create "$PNUM" --owner "$OWNER" --name "Target date" --data-type DATE

FIELDS=$(gh project field-list "$PNUM" --owner "$OWNER" --format json)
FSTART=$(echo "$FIELDS" | jq -r '.fields[] | select(.name=="Start date") | .id')
FEND=$(echo "$FIELDS" | jq -r '.fields[] | select(.name=="Target date") | .id')

# titulo | inicio | fim | fechada (s/n) | descricao
TASKS=(
"Estudar fundamentos de Godot|2026-11-23|2026-11-27|s|Aprendizado de Godot: cenas, nós, GDScript, TileMap, física."
"Analisar o livro e definir o conceito do jogo|2026-12-06|2026-12-06|n|Extrair do livro os elementos de jogo: ciclo dia/noite, alho, estacas, espelhos, cruzes, Ben Cortman."
"Criar repositório, README e primeiro commit|2026-12-06|2026-12-06|n|Repositório no GitHub com README, .gitignore e CREDITS.md."
"Criar Project (Roadmap) e issues|2026-12-06|2026-12-06|n|Cronograma em Gantt com todas as tarefas."
"Baixar assets do itch.io e preencher CREDITS.md|2026-12-06|2026-12-06|n|Tileset, sprites do jogador e vampiros, UI e sons. Registrar autor, link e licença."
"Configurar projeto Godot e estrutura de pastas|2026-12-06|2026-12-06|n|Criar projeto Godot 4, pastas assets/scenes/scripts, resolução e input map."
"Jogador: movimento e câmera|2026-12-06|2026-12-06|n|CharacterBody2D, movimento 8 direções, câmera seguindo o jogador."
"Mapa top-down: cidade e casa|2026-12-06|2026-12-06|n|TileMap com ruas, casas e a casa do Neville, com colisões."
"Ciclo dia/noite|2026-12-06|2026-12-06|n|Relógio do jogo, escurecimento (CanvasModulate), eventos de anoitecer e amanhecer."
"Itens coletáveis e inventário|2026-12-06|2026-12-07|n|Comida, madeira, alho e estacas no mapa; inventário simples."
"Barras de fome e saúde|2026-12-07|2026-12-07|n|Fome e saúde com HUD; consumo de comida."
"Inimigos vampiros (IA)|2026-12-07|2026-12-07|n|Vampiros que surgem à noite e perseguem o jogador ou a casa; Ben Cortman gritando."
"Defesa da casa: estacas, alho e barricadas|2026-12-07|2026-12-07|n|Ataque com estaca, alho que repele, tábuas nas janelas."
"Menu, game over e vitória|2026-12-07|2026-12-07|n|Tela inicial, tela de derrota e vitória ao sobreviver às noites."
"Áudio: música e efeitos|2026-12-07|2026-12-07|n|Sons e música do itch.io."
"Testes e correção de bugs|2026-12-07|2026-12-07|n|Jogar do início ao fim e corrigir problemas."
"Exportar build do jogo|2026-12-07|2026-12-07|n|Exportar HTML5 ou executável e anexar na release."
"Criar site no GitHub Pages|2026-12-07|2026-12-07|n|Página com sinopse, controles, prints, download e créditos."
"Revisão final e entrega|2026-12-07|2026-12-07|n|Conferir README, Gantt, commits, site e enviar até 23:59."
)

for T in "${TASKS[@]}"; do
  IFS='|' read -r NAME START END CLOSED BODY <<< "$T"
  URL=$(gh issue create --title "$NAME" --body "$BODY")
  ITEM=$(gh project item-add "$PNUM" --owner "$OWNER" --url "$URL" --format json | jq -r .id)
  gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$FSTART" --date "$START"
  gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$FEND" --date "$END"
  if [ "$CLOSED" = "s" ]; then gh issue close "$URL"; fi
  echo "OK: $NAME"
done

echo "Pronto. Abra o Project, crie uma view 'Roadmap' e use Start date / Target date."
