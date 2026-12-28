# Encore — Sheet Music

Aplicação web instalável para consultar partituras PDF no Surface.

## Publicar no GitHub Pages

1. Cria um repositório GitHub vazio chamado `estante-surface`.
2. Envia para a raiz do repositório todos os ficheiros desta pasta.
3. Em **Settings → Pages**, escolhe **GitHub Actions** como origem.
4. Quando a ação terminar, abre o endereço mostrado em **Settings → Pages** no Surface.
5. No Edge, usa **… → Apps → Install this site as an app**.

Os PDFs são guardados no armazenamento local do Surface. A publicação da aplicação não envia os PDFs para o GitHub. O primeiro carregamento do leitor PDF requer ligação à internet.

## Uso local

No Windows, abre `abrir-estante.cmd`. O iniciador local serve a aplicação em `http://localhost:8765/`.

