#!/usr/bin/env bash
echo "========================================================"
echo "  MTV RETRO VISUALIZER (ANOS 90) - EDICAO PC TELA CHEIA"
echo "========================================================"
echo "Iniciando servidor local na porta 8090..."
xdg-open "http://localhost:8090/index.html" 2>/dev/null &
python3 -m http.server 8090
