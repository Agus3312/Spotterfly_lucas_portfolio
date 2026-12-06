#!/bin/sh
# Uso: ./cambiar-dominio.sh https://www.tudominio.com
# Reemplaza la URL del sitio en index.html, sitemap.xml y robots.txt (canonical, Open Graph, datos estructurados).
set -e
NEW="${1%/}"
[ -z "$NEW" ] && { echo "Uso: $0 https://www.tudominio.com"; exit 1; }
OLD="https://spotterfly-lucas.vercel.app"
sed -i.bak "s#$OLD#$NEW#g" index.html sitemap.xml robots.txt && rm -f index.html.bak sitemap.xml.bak robots.txt.bak
sed -i.bak "s#^OLD=.*#OLD=\"$NEW\"#" "$0" && rm -f "$0.bak"
echo "Listo: ahora el sitio apunta a $NEW"
