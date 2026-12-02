# Regras comuns de `review` e `rereview`

O escopo (o que revisar) é definido por cada skill e por "Fonte do código". As demais regras dizem como olhar.

As regras ficam em três arquivos nesta pasta:

| Arquivo | Quando ler |
|---|---|
| `criteria.md` (este) | Sempre |
| `api.md` | Stack com .NET |
| `front.md` | Stack com Angular, React ou Next.js |

Em PR misto, ler os dois. Cada regra de `api.md` e `front.md` vale só para os arquivos do seu stack. Se não conseguir ler um arquivo necessário, parar e avisar.

## Projeto e stack

Formato de chamada: `/review <projeto> <pr>` e `/rereview <projeto> <pr>`.

| Projeto | Repositório | Stack | Regras |
|---|---|---|---|
| `renovapi` | `RenovSmart.Api` | .NET C# | `api.md` |
| `renovfront` | `RenovSmart.Front` | Angular | `front.md` |
| `renovhub` | `Renov.HubFront` | Next.js e React | `front.md` |
| `renovhome` | `Renov.Home` | React com Vite | `front.md` |

O nome do projeto não diferencia maiúsculas de minúsculas.

### Projeto conhecido

Usar o stack da tabela, sem pedir confirmação.

O repositório é o que tem o nome da tabela no remoto `origin`. Se o diretório atual for outro, procurar a pasta dele entre os diretórios de trabalho da sessão e as pastas vizinhas, informar o caminho e rodar os comandos `git` e `gh` de dentro dela (`cd` antes). Se não achar, parar e perguntar. Nunca revisar o PR de um número em outro repositório.

### Projeto não informado ou desconhecido

Vale também para uma chamada só com o número (`/review 1234`): o número é o PR. O repositório é o do diretório atual.

Detectar o stack pelas extensões e caminhos dos arquivos alterados no PR:
- `.ts`, `.html`, `.scss` com caminhos `component`, `module`, `service`: Angular/TypeScript
- `.cs`, `.csproj`: .NET C#
- `.tsx`, `.jsx`: React ou Next.js
- Pode ser misto (ex.: frontend Angular e backend .NET)
- Quando o PR tiver arquivos de front (inclusive `.ts` fora desses caminhos ou `.json` de i18n), conferir o framework no `package.json`

Exibir e aguardar a confirmação antes de continuar. Com um nome desconhecido, dizer que ele não está na tabela.
> "Detectei o seguinte stack: **[stack]**. Está correto? Se não, me diga qual é o stack correto."

Se o usuário corrigir, usar o stack informado. Para um stack que não é .NET, Angular, React nem Next.js, valem só as regras deste arquivo.

## Fonte do código

`gh pr diff <número>` define **o que** revisar. O **contexto** vem do fluxo local ou do remoto. A preferência é deixar o local igual ao remoto.

**No fluxo local, as alterações ainda não enviadas (não commitadas ou commitadas sem `push`) também entram na revisão, mas só as feitas em arquivos que já estão no PR** (`gh pr diff <número> --name-only`). Todo item que vier delas é marcado como **"ainda não enviado"**. Onde diferirem do diff do PR, vale a versão local. Para encontrá-las, usar `git diff HEAD -- <arquivos do PR>` e `git diff origin/<headRefName>...HEAD -- <arquivos do PR>`. Alterações em arquivos fora do PR não são revisadas. No fluxo remoto, só o `gh pr diff` é revisado.

### Escolher o fluxo

Rodar `git fetch origin` e comparar `git branch --show-current`, `git worktree list`, `git status --porcelain` e `git rev-list --left-right --count HEAD...origin/<headRefName>` (o primeiro número são os commits não enviados, o segundo quanto está atrás do remoto; antes do checkout, comparar a branch do PR no lugar de `HEAD`).

Conferir todas as linhas, em sequência. Escolher o remoto encerra a conferência.

| Ordem | Situação | O que fazer | Se o usuário não quiser |
|---|---|---|---|
| 1 | Diretório em outra branch | Perguntar se pode fazer o checkout da branch do PR. Se houver alteração não commitada, avisar na mesma pergunta, pois ela pode ir junto para a branch do PR | **Remoto** |
| 2 | Alteração não commitada | Perguntar: local ou remoto. No local, usar os arquivos como estão no local; no remoto, os arquivos remotos | |
| 3 | Atrás do remoto | Avisar, pedir o `git pull` e esperar | **Remoto** |
| 4 | Commits não enviados, sem estar atrás do remoto | Avisar, pedir o `git push` e esperar | **Local**, que está mais atualizado |
| 5 | Local igual ao remoto | **Local**, sem perguntar | |

- A skill **nunca faz `pull` nem `push`**: só avisa e pede ao usuário.
- Depois de cada ação do usuário, conferir de novo.
- Com commits dos dois lados, pedir o `pull` e depois o `push`. Se o usuário não quiser o `pull`, seguir pelo **remoto**.
- Se algo falhar (checkout, `pull`, `push`, fetch ou leitura da branch), **parar, mostrar o motivo e perguntar como prosseguir**. Sem `stash`, `reset`, checkout de arquivo ou outro contorno.
- Se a branch do PR estiver em outro worktree, a ordem 1 não se aplica: as demais valem naquele worktree, informando o caminho.
- Quando houver confirmação de stack, a primeira pergunta vai na mesma mensagem.

### Local

- Ler e buscar com as ferramentas de leitura e busca, pedindo só o trecho necessário em arquivo grande.

### Remoto

- Buscar com `git grep -n <padrão> origin/<headRefName> -- <pasta>`, que traz o número da linha. Para o trecho em volta, usar `-C <linhas>`.
- Listar arquivos de uma pasta com `git ls-tree --name-only origin/<headRefName> <pasta>/`.
- Usar `git show origin/<headRefName>:<arquivo>` só quando precisar do arquivo inteiro.

### Arquivos irmãos

Antes de apontar inconsistência ou estilo, listar a pasta e comparar com um ou dois arquivos parecidos, mesmo que não estejam no PR, sem ler a pasta toda.

### Correção pedida no fluxo remoto

Editar exige o fluxo local: seguir a tabela de "Escolher o fluxo" antes de editar. Se não for possível chegar ao local, parar e perguntar como prosseguir.

## Segurança de execução

- Até o relatório, só leitura: não editar arquivo, não commitar, não rodar build nem testes. A única exceção é o checkout que o usuário aceitar em "Fonte do código".
- Não publicar nada no PR (comentário, review ou resposta).
- Depois do relatório, editar só quando o usuário pedir, e só o que foi pedido. Nunca commitar (o usuário usa `/commit`). Build e testes só se o usuário pedir.
- Nunca copiar valor de credencial para o relatório.

## Bugs potenciais

Lógica incorreta, condições de erro, comportamento inesperado em runtime e regressões.

## Padrões do framework e da linguagem

Convenções do stack do projeto ou do stack confirmado.

## Camadas

Lógica de domínio não vaza para a camada errada.

## Comentários

Em inglês, e só para um "porquê" não óbvio. `// TODO(tech debt): ...` em inglês é aceito.

## Nome de teste

Frase no presente, em português e sem `_`, que diz o comportamento que o teste prova. O formato de cada stack está em `api.md` e `front.md`.
- Dizer a regra, não o mecanismo: sem nome de método, propriedade ou extensão (`IsDoaNdoa`, `ExcludeDoaNdoa`) e sem `Retorna`/`Lanca` como muleta. Se o nome continua verdadeiro depois de um refactor, está certo.
- Colocar a condição no nome quando mais de um teste cobre a mesma unidade, com `Com`, `Sem` ou `Quando`.
- Um teste, uma regra: apontar quando o nome junta dois comportamentos. Julgar pelo sentido da frase.
- Quem vê só o nome na lista de falhas sabe qual regra quebrou, sem abrir o corpo.
- Não repetir no começo a entidade da classe de teste quando o nome da classe já diz.
- Quando os nomes no arquivo de teste ao redor usam outro estilo, apontar a diferença de nome como item numerado marcado como **observação**, não como falha. Diferença na montagem do teste é apontamento normal.

## Testes

Vale para teste criado ou alterado no PR. `api.md` acrescenta itens às listas de T3 e T4.

**T1. Não prova o que diz.** Apontar quando o nome promete uma regra que os asserts não verificam, ou quando o teste continua passando com a regra removida ou invertida.

**T2. Redundante.** Apontar quando outro teste, do PR ou já existente, prova a mesma regra pelo mesmo caminho, e a única diferença são dados que não mudam o resultado de nenhuma condição. O apontamento cita o outro teste. Casos de limite ou valores que caem em ramos diferentes não são redundantes.

**T3. Sem regra do projeto.** Apontar teste que só prova que algo pronto funciona:
- buscar por id e devolver
- só repassar uma chamada
- mapear campos de mesmo nome
- salvar e ler um campo simples
- ordenação, mesmo quando a tarefa pede uma ordem específica
- paginação simples
- validação nativa (`NotEmpty`, `MaximumLength` etc.). Regra geral, mesmo quando o limite vem de uma exigência externa

**Não apontar** quando o teste prova uma decisão do projeto. Se o teste cair nas duas listas, esta prevalece:
- filtro com regra, de permissão, loja ou tenant
- cálculo, soma ou agrupamento
- validação própria, ou validação nativa com condição (`When`)
- mapeamento com condição ou campo calculado
- mudança em código compartilhado

**T4. Preso à implementação.** Apontar teste que quebra quando a implementação muda e a regra continua igual:
- contagem de chamadas de mock (`Times.Once`, `Times.Never` e equivalentes) quando a chamada em si não é o comportamento testado
- texto literal de mensagem (conferir código ou enum). Comparar o texto é correto quando ele é o próprio resultado da funcionalidade, como o conteúdo de um arquivo exportado

Na dúvida, perguntar ao autor em vez de apontar.
