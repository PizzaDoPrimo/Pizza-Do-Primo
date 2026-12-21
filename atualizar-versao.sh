#!/bin/sh
# Rode antes de cada commit: marca uma versão nova para os apps se atualizarem sozinhos.
cd "$(dirname "$0")"
V=$(date -u +%Y%m%d%H%M%S)
printf '{"v":"%s"}\n' "$V" > version.json
sed -i "s/const APP_V=\"[^\"]*\"/const APP_V=\"$V\"/" index.html caixa/index.html
echo "versão $V"
