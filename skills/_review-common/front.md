# Regras de front (Angular, React e Next.js)

Aplicar quando o stack inclui Angular, React ou Next.js. Complementa `criteria.md`.

## Todos os fronts

- `pt-BR.json` e `en-US.json` com as mesmas chaves e a mesma quantidade de linhas.
- O front não converte data nem monta CSV ou planilha: a API entrega pronto. Formatar data para exibição é permitido.

## Angular

Não aplicar a React nem a Next.js.

- Sem componente `standalone`.
- Todo `subscribe` tem encerramento (`takeUntil` com `ngOnDestroy`, `async` ou o padrão do projeto).

## Nome de teste

Em teste escrito como `it('...')`, a frase é em português dentro do `it`, sem PascalCase e com acentuação permitida.

## Performance (só na `review`)

- Re-renders desnecessários por falta de memoização
- Dependências incorretas em hooks e effects
- Operações custosas no caminho de renderização
- Reconciliação excessiva
