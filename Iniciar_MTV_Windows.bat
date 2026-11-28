@echo off
chcp 65001 >nul
title MTV Retro Visualizer - Servidor Local
echo ========================================================
echo   MTV RETRO VISUALIZER (ANOS 90) - EDICAO PC TELA CHEIA
echo ========================================================
echo.
echo Iniciando servidor local na porta 8090 para liberar
echo todos os clipes VEVO/YouTube e Tela Cheia nativa...
echo.

where python >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8090/index.html
    python -m http.server 8090
    goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8090/index.html
    py -m http.server 8090
    goto :eof
)

echo Python nao encontrado no PATH, abrindo arquivo direto no navegador...
start "" "%~dp0index.html"
