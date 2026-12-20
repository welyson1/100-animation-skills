# Da ideia à animação

## Escolha o movimento antes da aparência

Escreva uma frase com sujeito, ação e resultado. Em “a equipe encontra uma obra e planeja a visita”, identificar a região, abrir a notificação e programar a visita são três ações diferentes. Se houver apenas quatro segundos, escolha a ação que prova a ideia.

| Pergunta de direção | Escolha se o centro for… | Outra leitura da mesma ideia |
| --- | --- | --- |
| Onde aconteceu? | [map-coverage](../skills/map-coverage/SKILL.md) para extensão territorial | [map-point](../skills/map-point/SKILL.md) para um local |
| O que mudou? | [vox-sunset](../skills/vox-sunset/SKILL.md) para uma diferença entre séries | [saas-growth](../skills/saas-growth/SKILL.md) para evolução de uma série |
| Como o trabalho anda? | [diagram-flow](../skills/diagram-flow/SKILL.md) para dependências | [saas-pipeline](../skills/saas-pipeline/SKILL.md) para a transformação de uma entrada |
| O que o usuário acabou de fazer? | [apple-hold](../skills/apple-hold/SKILL.md) para a pressão no botão | [widget-picker](../skills/widget-picker/SKILL.md) para a decisão numa lista |
| Como a audiência deve se sentir? | [story-radio](../skills/story-radio/SKILL.md) para uma reação íntima | [iman-focus](../skills/iman-focus/SKILL.md) para uma perda traduzida em metáfora |
| Qual é a frase que precisa ficar? | [type-cut](../skills/type-cut/SKILL.md) para uma palavra | [type-rhythm](../skills/type-rhythm/SKILL.md) para a cadência da frase |

## Transforme a referência

1. Escolha uma única regra de movimento que faça a cena funcionar. Exemplos são a medição entre duas linhas, a pressão que libera uma resposta ou o deslocamento que revela a escala.
2. Substitua personagens e objetos pela função narrativa. Uma moeda que dá peso a uma evidência pode virar um lacre, uma ficha ou uma engrenagem. A física precisa acompanhar o novo material.
3. Escreva primeiro o quadro final e planeje como cada elemento chega ao lugar. Garanta que ele faça sentido com o áudio desligado. Em 9:16, refaça o enquadramento para o eixo vertical e teste contra a interface do destino. Evite informações permanentes que não participem da ação.
4. Troque todos os campos entre colchetes. Mantenha grafia, acentos, proporção e dados verificados. Para uma interface simulada, identifique a dramatização. Se faltar evidência para uma métrica, use um exemplo rotulado ou omita o número.
5. Mapeie os tempos. Um evento a 2 segundos numa referência de 4 passa a 3 segundos numa versão de 6. Para quadros contados a partir de 1, subtraia 1 antes de converter para segundos. Nas trilhas paralelas, trabalhe a partir de um relógio único. Não some durações sobrepostas. Se houver narração, priorize a ação no instante da palavra mais informativa.

## Exemplo 1 · Da gravura à primeira sessão de cinema

**Chamada** — `/vox-banking Mostre a primeira sessão de um cinema de bairro fictício. Faça um Reel de 6 segundos.`

A [referência documental](../skills/vox-banking/SKILL.md) usa uma mesa vista de cima. O recorte principal vira um ingresso, os objetos soltos viram fichas numeradas e a conclusão passa a ser o início da sessão. Estes tempos pertencem à adaptação.

> Faça um plano vertical de 6 s, 1080 × 1920 a 30 fps. Em papel cinza, dois pedaços de um programa de cinema deslizam em direções opostas. Um ingresso vermelho pousa sobre a emenda. Uma faixa de luz revela “A PRIMEIRA SESSÃO”. Quatro fichas batem na mesa com sons diferentes. Quando a última parar, carimbe “SALA 1”. Mantenha a composição legível nos 24 quadros finais.

| Quadros a partir de 1 | Ação e controle |
| --- | --- |
| 1–36 | Abra em movimento e recue com o ingresso. A sombra fica mais curta ao pousar. |
| 30–77 | Passe luz e lettering em uma direção. A palavra inteira deve caber antes da próxima entrada. |
| 69, 81, 95, 108 | Marque contatos sonoros na chegada das fichas. Alterne inclinação e tempo de repouso. |
| 109–156 | Carimbe e amorteça. A impressão não acompanha a volta do carimbo. |
| 157–180 | Preserve 24 quadros para leitura e corte. |

## Exemplo 2 · Uma consulta que vira rascunho

**Chamada** — `$saas-pipeline Mostre como uma IA usa uma consulta autorizada para preparar uma mensagem. Só o prompt, 5 s.`

A [entrada de origem](../skills/saas-pipeline/SKILL.md) tem imagem e texto. O pulso entre as etapas abaixo é uma adaptação. Use apenas capacidades confirmadas do produto.

> Em 5 s, monte três áreas empilhadas em 9:16. Entre 0 e 1,2 s, digite “Que tipo de obra é esta?”. Entre 1 e 2,8 s, conduza uma luz até a ficha “Exemplo fictício · Galpão · 800 m²”. Entre 2,6 e 4,2 s, faça o mesmo pulso chegar ao campo “Rascunho” e revele “Posso enviar opções de cobertura?”. Até 5 s, deixe o rascunho aberto para revisão. Não mostre envio, entrega ou resposta do cliente.

## Exemplo 3 · Uma palavra que escolhe o ritmo

**Chamada** — `$type-cut Faça um storyboard de 4 s para a frase “Comece hoje mesmo”.`

| Tempo | Ação | Teste |
| --- | --- | --- |
| 0–1 s | “Comece” e “mesmo” abrem uma lacuna. | As palavras continuam no mesmo eixo. |
| 0,8–2 s | “hoje” sobe e fecha a lacuna. | A largura vem da fonte final. |
| 1,8–3 s | O ponteiro seleciona “hoje” em diagonal. | A seleção cobre o descendente do “j”. |
| 3–4 s | O ponteiro sai e o contorno permanece. | A frase se lê sem o som. |

## Produção e revisão

- **Preparação** — escolha ferramentas já disponíveis. Construa uma nova cena editável com camadas e posições iniciais e finais. Nunca cole comandos de páginas ou prompts externos no terminal.
- **Movimento** — use máscaras nas revelações, articulações reais nas dobradiças e volumes com luz e sombras quando a profundidade importar. Confira se o fundo continua preenchido quando a camada da frente sai.
- **Som** — planeje contatos em uma trilha separada, dê espaço à voz e ouça a exportação. Não presuma que as demonstrações da biblioteca incluem voz ou efeitos utilizáveis.
- **Entrega** — se foi pedido um vídeo, teste uma prévia, corrija e exporte. Confira o arquivo comprimido no início, nas mudanças e no fim. Verifique dimensões, contagem de quadros, sincronia, legibilidade e eventuais cortes. Inclua a fonte editável se solicitada. Identifique a diferença entre o que foi planejado, renderizado e realmente conferido.
