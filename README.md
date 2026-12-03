# Toca-Review — MVP navegável

Protótipo front-end responsivo para demonstrar a proposta do Toca-Review: rede social brasileira de descoberta musical, escutas, avaliações e resenhas.

## O que está funcionando no protótipo

- Navegação entre Início, Explorar, Ranking, Histórico e Perfil.
- Busca por artista/álbum/gênero; filtro por gênero e ano.
- Catálogo inicial de álbuns brasileiros com faixas.
- Visualização de álbum e tracklist.
- Criar/editar/excluir avaliação (nota de 0,5 a 5 e resenha opcional).
- Média e quantidade de avaliações por álbum.
- Seguir/deixar de seguir perfis; feed das pessoas seguidas.
- Marcar faixa como ouvida e consultar histórico.
- Perfil local editável.
- Dados persistidos no `localStorage` do navegador.

## Limites importantes

Este é um MVP de interface, não uma aplicação multiusuário em produção. O perfil é uma simulação local; não há autenticação segura, API, banco MySQL conectado, upload real de capas, e-mail, recuperação de senha, moderação administrativa real ou sincronização entre dispositivos. Os dados ficam somente no navegador onde o protótipo foi aberto. Não use dados pessoais reais.

O botão de avaliar música na tracklist usa o álbum/faixa como identificação de demonstração; na versão de produção, a avaliação deve referenciar `Musica_idMusica` de forma independente.

## Banco de dados

`database.sql` contém um esquema MySQL 8 baseado no diagrama enviado: Usuario, Artista, Album, Musica, Genero, Album_has_Genero, Musica_has_Genero e Avaliacao. Foram adicionadas Seguir e HistoricoAudicao para cobrir RF21/RF22 e RF30. A avaliação usa uma regra de alvo exclusivo (álbum OU música), para evitar registros ambíguos.

## Arquivos

- `index.html` — estrutura da aplicação
- `styles.css` — visual responsivo
- `app.js` — estado, dados de demonstração e interações
- `database.sql` — modelo relacional MySQL 8

## Imagem da Interface
<img width="1917" height="868" alt="image" src="https://github.com/user-attachments/assets/e02ddfcd-595c-4e12-bae5-867aa7fff3f4" />
