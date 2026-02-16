#!/bin/bash

# Script de Importação de Banco de Dados - App Bar Cash

ARQUIVO_SQL="schema_banco.sql"
NOME_BANCO="appBarCash"

clear
echo "==================================================="
echo "  IMPORTAÇÃO DE BANCO DE DADOS - APP BAR CASH"
echo "==================================================="
echo ""

# Verifica se o arquivo SQL existe
if [ ! -f "$ARQUIVO_SQL" ]; then
    echo "[ERRO] O arquivo '$ARQUIVO_SQL' não foi encontrado nesta pasta."
    echo "Certifique-se de que o script SQL está junto com este arquivo."
    exit 1
fi

echo "Este script irá criar o banco de dados '$NOME_BANCO' e importar as tabelas."
echo "Você precisará informar o USUÁRIO e SENHA do MySQL."
echo ""
echo "(Geralmente o usuário padrão é 'root')"
echo ""

read -p "Digite o USUÁRIO do MySQL (ex: root): " USUARIO_MYSQL

if [ -z "$USUARIO_MYSQL" ]; then
    USUARIO_MYSQL="root"
    echo "Usando usuário padrão: root"
fi

echo ""
echo "Agora digite a SENHA do MySQL para o usuário '$USUARIO_MYSQL'."
echo "(A senha não aparecerá enquanto você digita)"
echo ""

# Cria o banco se não existir
echo "Criando banco de dados se não existir..."
mysql -u "$USUARIO_MYSQL" -p -e "CREATE DATABASE IF NOT EXISTS $NOME_BANCO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

if [ $? -ne 0 ]; then
    echo ""
    echo "[ERRO] Falha ao conectar ou criar o banco de dados."
    echo "Verifique se a senha está correta e se o MySQL está rodando."
    exit 1
fi

# Importa o arquivo SQL
echo ""
echo "Importando estrutura das tabelas..."
# Nota: O comando anterior já pediu a senha, mas para redirecionamento precisamos pedir novamente ou usar config
# Uma forma mais limpa é pedir a senha uma vez e usar client config, mas aqui vamos deixar o mysql pedir
mysql -u "$USUARIO_MYSQL" -p "$NOME_BANCO" < "$ARQUIVO_SQL"

if [ $? -ne 0 ]; then
    echo ""
    echo "[ERRO] Ocorreu um erro durante a importação."
    exit 1
fi

echo ""
echo "==================================================="
echo "  SUCESSO! BANCO '$NOME_BANCO' IMPORTADO."
echo "==================================================="
echo ""
read -p "Pressione ENTER para sair..."
