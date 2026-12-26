#!/bin/sh
# src/ içindeki dört dosyayı tek bir index.html yapar
cd "$(dirname "$0")" || exit 1
{ cat src/head.html; echo '<script>{'; echo '"use strict";'; cat src/engine.js src/pdfin.js src/ui.js; echo '}</script></body></html>'; } > index.html
