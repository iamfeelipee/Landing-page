@echo off
echo === Configurando o repositório Git para a Landing Page ===
echo.

REM Inicializar repositório Git
echo Inicializando repositório Git...
git init
echo.

REM Adicionar arquivos
echo Adicionando arquivos ao Git...
git add .
echo.

REM Fazer o commit inicial
echo Fazendo commit inicial...
git commit -m "Versão inicial da Landing Page Sofisticada"
echo.

echo === Configuração local concluída! ===
echo.
echo Para enviar para o GitHub, execute os seguintes comandos:
echo.
echo 1. Crie um novo repositório no GitHub em: https://github.com/new
echo 2. Não inicialize o repositório com README, .gitignore ou licença
echo 3. Copie a URL do seu repositório (algo como https://github.com/seu-usuario/nome-do-repositorio.git)
echo 4. Execute os comandos abaixo, substituindo a URL de exemplo pela URL do seu repositório:
echo.
echo    git remote add origin https://github.com/seu-usuario/nome-do-repositorio.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 5. Atualize a página do GitHub para verificar se os arquivos foram enviados com sucesso.
echo.
echo === Feito! ===

pause 