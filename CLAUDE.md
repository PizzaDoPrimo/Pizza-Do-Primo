# Pizza do Primo
- `index.html` = cardápio dos clientes; `caixa/index.html` = app do caixa (equipe); `firestore.rules` = regras que o dono cola à mão no Firebase.
- Antes de CADA commit que mude os apps, rode `./atualizar-versao.sh`: ele grava `version.json` e o `APP_V` nos dois HTML. Os apps checam `version.json` a cada minuto e se recarregam sozinhos quando muda (o cardápio só recarrega com o carrinho vazio).
- Mudança em `firestore.rules` só vale depois que o dono colar no Firebase Console.
- Promoções: criadas na aba Promoções do caixa, gravadas em `config/loja` > `promos`; o cardápio calcula o preço na hora. Se mudar preço no `MENU` do cardápio, mude também `PRECO_G` no caixa.
- Taxa de entrega: mudada na aba Promoções do caixa, gravada em `config/loja` > `taxaEntrega` ({valor, ativa, ate}); sem nada gravado vale `TAXA_PADRAO`, igual nos dois HTML.
- Meus pedidos (cardápio): os pedidos ficam no `localStorage` do cliente (`meusPedidos`); a situação vem de `config/loja` > `andamento` ({id:{s,t}}), gravada por `mudaStatus` no caixa. Esse documento é público: nunca pôr dado do cliente nele, e nunca liberar leitura de `pedidos_publicos` por código.
