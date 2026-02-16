@echo off
chcp 65001 > nul
cls
echo ===================================================
echo   IMPORTACAO DE BANCO DE DADOS - APP BAR CASH
echo ===================================================
echo/

set "ARQUIVO_SQL=schema_banco.sql"
set "NOME_BANCO=appBarCash"

if not exist "%ARQUIVO_SQL%" (
    echo [ERRO] O arquivo "%ARQUIVO_SQL%" nao foi encontrado nesta pasta.
    echo Certifique-se de que o script SQL esta junto com este arquivo BAT.
    echo/
    pause
    exit /b
)

echo Este script ira criar o banco de dados "%NOME_BANCO%" e importar as tabelas.
echo Voce precisara informar o USUARIO e SENHA do MySQL.
echo/
echo (Geralmente o usuario padrao eh 'root')
echo/

set /p USUARIO_MYSQL=Digite o USUARIO do MySQL (ex: root): 

echo/
echo Agora digite a SENHA do MySQL para o usuario "%USUARIO_MYSQL%".
echo (A senha nao aparecera enquanto voce digita)
echo/

:: Cria o banco se não existir
echo Criando banco de dados...
mysql -u %USUARIO_MYSQL% -p -e "CREATE DATABASE IF NOT EXISTS %NOME_BANCO% CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

if %ERRORLEVEL% NEQ 0 (
    echo/
    echo [ERRO] Falha ao conectar ou criar o banco de dados.
    echo Verifique se a senha esta correta e se o MySQL esta rodando.
    pause
    exit /b
)

:: Importa o arquivo SQL
echo/
echo Importando estrutura das tabelas...
mysql -u %USUARIO_MYSQL% -p%SENHA_MYSQL% %NOME_BANCO% < "%ARQUIVO_SQL%"

if %ERRORLEVEL% NEQ 0 (
    echo/
    echo [ERRO] Ocorreu um erro durante a importacao.
    pause
    exit /b
)

echo/
echo ===================================================
echo   SUCESSO! BANCO "%NOME_BANCO%" IMPORTADO.
echo ===================================================
echo/
pause
