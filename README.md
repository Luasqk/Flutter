## Descrição

O **Saborê** é um aplicativo mobile em Flutter para descobrir receitas, pesquisar por nome, consultar ingredientes e modo de preparo e salvar favoritos. Os dados vêm da API pública [DummyJSON Recipes](https://dummyjson.com/docs/recipes).

## Funcionalidades

- **Tela principal:** identidade do app e acesso direto à listagem, à pesquisa e aos favoritos.
- **Listagem:** receitas carregadas da API, com nome e imagem (ícone alternativo se a imagem falhar) e rolagem.
- **Pesquisa:** busca remota por nome, com remoção de espaços, recusa de consulta vazia e opção de limpar ou voltar à listagem.
- **Detalhes:** ingredientes, modo de preparo numerado, tempos, porções, avaliação e tipo de refeição, com rolagem para conteúdo longo.
- **Favoritos:** adicionar e remover receitas durante a sessão, sem duplicatas, com tela própria para consulta.
- **Carregamento:** indicador de progresso e botões desabilitados durante a busca, evitando cliques repetidos.
- **Tratamento de erros:** mensagens claras para falha de rede, erro de status e resposta inválida, com botão "Tentar novamente".
- **Estados vazios:** mensagens distintas para busca sem resultados, falha de conexão e favoritos vazios.
- **Navegação:** abertura do detalhe e retorno à listagem preservando a busca e a rolagem.
