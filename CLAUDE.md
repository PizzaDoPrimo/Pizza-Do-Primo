# Pizza do Primo
- `index.html` = cardápio dos clientes; `caixa/index.html` = app do caixa (equipe); `firestore.rules` = regras que o dono cola à mão no Firebase.
- Antes de CADA commit que mude os apps, rode `./atualizar-versao.sh`: ele grava `version.json` e o `APP_V` nos dois HTML. Os apps checam `version.json` a cada minuto e se recarregam sozinhos quando muda (o cardápio só recarrega com o carrinho vazio).
- Mudança em `firestore.rules` só vale depois que o dono colar no Firebase Console.
