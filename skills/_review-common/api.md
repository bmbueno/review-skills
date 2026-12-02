# Regras de API (.NET)

Aplicar quando o stack inclui .NET. Complementa `criteria.md`.

## Camadas

Regra de negócio fica no validator, sem `throw` em handler ou entidade.

**Entidade:** nunca tem `throw`, nem com comentário.

**Handler, `throw` aceito sem comentário, só nestes dois casos:**
- "não encontrado", quando é claramente a busca da própria entidade
- `throw` dentro de um `try` cujo `catch` trata essa exception, sem relançar

A "própria entidade" é a relacionada ao request/handler. O "não encontrado" dela dispensa comentário mesmo quando a busca tem filtro (ex.: empresa ou loja).

**Handler, qualquer outro `throw`:** precisa de um comentário em inglês explicando o porquê; sem o comentário, apontar. Ex.: "não encontrado" de outra entidade.

**Vazamento em handler e job:** apontar exception que vaza, inclusive a que vem de service ou integração chamados por eles. Ela é tratada com `try/catch` ou evitada na entrada do request, pelo validator. Service e integração podem lançar exception, desde que ela não vaze pelo handler ou job. Os `throw` aceitos no handler, pelas regras acima, não contam como vazamento. No job não há `throw` aceito: nada pode vazar.

**Regra de negócio:** vai para o validator sempre que possível. O comentário só a justifica no handler se explicar por que ela não pode ficar no validator; caso contrário, apontar.

## .NET

- **`try/catch`:** apontar o `catch` que só relança, está vazio ou não faz nada em relação à exception (silencia o erro). Tratar é agir sobre o erro; registrar em log conta.
- **Arquivos:** `Validator` e `Spec` em arquivo próprio. **Exceção:** specs no mesmo arquivo quando são variações da mesma entidade devolvida (ex.: uma devolve a classe e outra o DTO dela, sobrecargas, singular e plural).
- **DTO no mesmo arquivo:** vale só para DTO. Um DTO usado só por quem está no mesmo arquivo pode ficar nele (ex.: o DTO filho usado só pelo DTO pai, ou o DTO de resposta usado só pelo próprio handler). Se algo de fora o referencia (outro DTO, handler, service etc.), vai para arquivo próprio. A referência do controller ao DTO de resposta (ex.: no retorno da rota) não conta como uso externo.
- **Índice único:** não substitui a validação; a unicidade é validada no validator. Com soft-delete, apagar e reinserir o mesmo conjunto bate no índice.
- **Configuração global:** funcionalidade não altera configuração global ou compartilhada (`MapsterSettings`, `Startup`/`Program`, classes base, extensões comuns, `Directory.Build.props`) sem um motivo específico dela. Sem motivo, sugerir a solução local usada pelas outras funcionalidades.

## Migrations

Nunca criar nem escrever migration: só revisar.

- **Quantidade:** com mais de 2 migrations no PR, **sugerir**, sem impor, unir em até 2 e regerar depois de todas as correções da revisão.
- **SQL puro:** livre para dados (`INSERT`, `UPDATE`, `DELETE`, seed). Para estrutura (tabela, coluna, constraint, índice), a alteração vem da entidade mapeada, gerada pelo EF; SQL puro só com um comentário curto na própria migration explicando o porquê.

## Nome de teste

- PascalCase e sem acento (`PedidoDoaNaoApareceNaListagemDePedidos`).
- Condição no nome: `AvaliacaoComPedidoDoaEConsideradaDoa`, `AvaliacaoSemPedidoCarregadoNaoEConsideradaDoa`.
- Dois comportamentos no mesmo nome: `PedidoCanceladoSaiDaListagemEDevolveOCupom`. O "E" que é o verbo "é" não conta (`AvaliacaoComPedidoDoaEConsideradaDoa`).

## Testes

**T3, também não apontar:** "não encontrado" lançado pelo handler (o teste fica junto dos testes do handler).

**T4, também apontar:** tipo de exception para regra do validator (conferir o `ErrorCode`). Para exception aceita no handler (ver "Camadas"), conferir o tipo é correto: no `NotFoundException`, por exemplo, ele define o 404.
