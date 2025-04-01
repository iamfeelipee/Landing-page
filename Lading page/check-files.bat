@echo off
echo === Verificando arquivos da Landing Page ===
echo.

echo Verificando arquivos principais...
if exist index.html (
    echo [OK] index.html encontrado.
) else (
    echo [ERRO] index.html não encontrado!
)

if exist styles.css (
    echo [OK] styles.css encontrado.
) else (
    echo [ERRO] styles.css não encontrado!
)

if exist script.js (
    echo [OK] script.js encontrado.
) else (
    echo [ERRO] script.js não encontrado!
)

echo.
echo Verificando pasta de imagens...
if exist images (
    echo [OK] Pasta images/ encontrada.
    
    echo     Verificando arquivos SVG importantes...
    if exist images\logo.svg (
        echo     [OK] logo.svg encontrado.
    ) else (
        echo     [ERRO] logo.svg não encontrado!
    )
    
    if exist images\hero-image.svg (
        echo     [OK] hero-image.svg encontrado.
    ) else (
        echo     [ERRO] hero-image.svg não encontrado!
    )
    
    if exist images\pattern.svg (
        echo     [OK] pattern.svg encontrado.
    ) else (
        echo     [ERRO] pattern.svg não encontrado!
    )
    
    if exist images\portfolio1.svg (
        echo     [OK] portfolio1.svg encontrado.
    ) else (
        echo     [ERRO] portfolio1.svg não encontrado!
    )
    
    if exist images\portfolio2.svg (
        echo     [OK] portfolio2.svg encontrado.
    ) else (
        echo     [ERRO] portfolio2.svg não encontrado!
    )
    
    if exist images\portfolio3.svg (
        echo     [OK] portfolio3.svg encontrado.
    ) else (
        echo     [ERRO] portfolio3.svg não encontrado!
    )
) else (
    echo [ERRO] Pasta images/ não encontrada!
)

echo.
echo === Verificação concluída! ===
echo Se algum arquivo estiver faltando, verifique se ele foi criado corretamente.
echo.

pause 