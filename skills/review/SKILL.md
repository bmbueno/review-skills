---
name: review
description: Analisa um PR buscando bugs potenciais, inconsistências, code smells e padrões do framework/linguagem envolvido
argument-hint: <projeto> <pr>
arguments: [project, pr]
---

**Argumentos:** `$ARGUMENTS`

Leia `~/.claude/skills/_review-common/criteria.md` antes de começar e siga o que está lá. Ele diz quando ler também `api.md` e `front.md`, da mesma pasta. Se não conseguir ler, pare e avise.

## Passos

**1. Identificar projeto e PR**
O formato é `<projeto> <pr>`. Um número é o PR; a outra palavra é o projeto. Resolva o projeto conforme "Projeto e stack" nas regras comuns.

Sem número de PR:
- Execute `gh pr list` no repositório do projeto e exiba os PRs abertos
- Peça ao usuário para informar o número desejado
- Aguarde a resposta antes de continuar

**2. Buscar dados do PR**
Execute em paralelo:
- `gh pr view <número> --json title,body,headRefName,baseRefName,state`
- `gh pr diff <número>` — diff completo

**3. Definir o stack e escolher o fluxo**
Conforme "Projeto e stack" e "Fonte do código" nas regras comuns. Faça a confirmação do stack (só com projeto não informado ou desconhecido) e, se for o caso, as perguntas de "Fonte do código". Aguarde a resposta quando perguntar. Leia `api.md`, `front.md` ou os dois, conforme o stack.

**4. Analisar**
Faça a análise você mesmo, em **português**, sobre o diff inteiro, lendo o contexto conforme "Fonte do código".

De `criteria.md`: bugs potenciais, padrões do framework, camadas, comentários, nome de teste e testes (T1 a T4). De `api.md` e `front.md`: todas as regras do stack.

Critérios só desta skill:

1. **Inconsistências e estilo** — a mesma coisa feita de formas diferentes no codebase, ou código fora do padrão do arquivo (nomes, organização, jeito de montar um handler ou um teste). Para nome de teste, vale "Nome de teste" em `criteria.md` e no arquivo do stack

2. **Code smells** — duplicação, constantes hardcoded repetidas, abstrações desnecessárias, código morto

3. **Responsabilidades e complexidade** — avaliados juntos:
   - Coesão de métodos: funções longas demais, propósito único violado, lógica difícil de seguir em uma leitura
   - Complexidade ciclomática: muitos `if/else` aninhados, condicionais obscuras, fluxo de execução difícil de rastrear
   - SRP em serviços/classes: acoplamento excessivo

4. **Performance**
   - *Geral (qualquer stack)*: complexidade algorítmica desnecessária (O(n²) onde O(n) é possível), operações custosas em loops, buscas repetidas em estruturas não indexadas
   - *Frontend*: os itens de "Performance" em `front.md`

5. **Nomenclatura** — variáveis, métodos, classes e atributos: clareza, intenção revelada, consistência com convenções da linguagem/framework e do restante do codebase

**5. Relatório**
Lista numerada em sequência única (1, 2, 3...), sem tabela e sem reiniciar a numeração, para o usuário citar um item só pelo número. Cada item diz o problema e a correção sugerida. Perguntas ao autor entram na mesma sequência.

Se nada for encontrado, diga isso.

**6. Depois**
Fique disponível para perguntas. Nas respostas seguintes, mantenha os números já dados; item novo recebe o próximo número livre. Quando o usuário citar um número, aja só nesse item. Correções seguem "Segurança de execução" e "Fonte do código".
