# Guia de Upload para GitHub

Este guia explica passo a passo como fazer o upload deste projeto para o GitHub.

## Pré-requisitos

1. Uma conta GitHub (crie uma em https://github.com/signup)
2. Git instalado no seu computador (baixe em https://git-scm.com/downloads)

## Passos detalhados

### 1. Verifique se todos os arquivos estão presentes

Execute o arquivo `check-files.bat` para verificar se todos os arquivos necessários estão presentes. Resolva quaisquer problemas antes de continuar.

### 2. Crie um novo repositório no GitHub

1. Acesse https://github.com/new
2. Dê um nome ao repositório (ex: "landing-page-sofisticada")
3. Adicione uma descrição (opcional): "Landing page moderna e sofisticada com animações"
4. Deixe o repositório como público para que outras pessoas possam ver
5. **IMPORTANTE:** NÃO inicialize o repositório com README, .gitignore ou licença
6. Clique em "Create repository"

### 3. Prepare seu projeto local

Execute o arquivo `github-setup.bat` para:
- Inicializar um repositório Git local
- Adicionar todos os arquivos
- Fazer o commit inicial

### 4. Conecte ao GitHub e faça o upload

Após criar o repositório no GitHub, você verá uma página com instruções. Copie os comandos na seção "…or push an existing repository from the command line".

Abra o Prompt de Comando (ou PowerShell) na pasta do seu projeto e cole os comandos:

```bash
git remote add origin https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git
git branch -M main
git push -u origin main
```

Substitua `SEU-USUARIO` e `NOME-DO-REPOSITORIO` com seus valores reais.

### 5. Configure o GitHub Pages

1. No seu repositório no GitHub, vá para "Settings"
2. Na barra lateral esquerda, clique em "Pages"
3. Na seção "Source", selecione "main" (ou "master") e pasta "/ (root)"
4. Clique em "Save"
5. Aguarde alguns minutos e sua landing page estará disponível no link fornecido, normalmente:
   `https://SEU-USUARIO.github.io/NOME-DO-REPOSITORIO/`

## Problemas comuns e soluções

### 1. Erro "fatal: not a git repository"

Significa que você está tentando executar um comando Git em uma pasta que não foi inicializada como repositório Git. Execute `git init` primeiro.

### 2. Erro "Permission denied (publickey)"

Ocorre se você estiver tentando usar SSH sem ter configurado uma chave SSH. Use HTTPS em vez disso.

### 3. Erro "failed to push some refs"

Geralmente ocorre quando o repositório remoto tem alterações que não existem localmente. Use `git pull --rebase origin main` antes de tentar fazer push novamente.

### 4. Arquivos muito grandes (erro "large files")

GitHub tem um limite de 100MB por arquivo. Se tiver algum arquivo maior que isso, considere usar o Git LFS.

## Contato para suporte

Se continuar enfrentando problemas, você pode abrir uma issue no próprio GitHub ou entrar em contato diretamente com o desenvolvedor. 