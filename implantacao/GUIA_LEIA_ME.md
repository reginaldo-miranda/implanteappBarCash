# Guia de Implantação Web (Cliente)

Para rodar o sistema no navegador na máquina do cliente, siga estes passos:

## Requisitos
Certifique-se de que o computador do cliente tenha o **Node.js** instalado.

## Como Iniciar
Criei scripts automáticos para facilitar o processo. Basta executar o arquivo correspondente ao sistema operacional do cliente.

### Windows
1. Vá até a pasta do projeto.
2. Dê um duplo clique no arquivo:
   `start-web-client.bat`

### Mac / Linux
1. Abra o terminal na pasta do projeto.
2. Execute o comando:
   `./start-web-client.sh`

## O que vai acontecer?
1. O script iniciará automaticamente a **API (Servidor)** em segundo plano.
2. Em seguida, iniciará o **Sistema Web** no navegador padrão.
3. O sistema estará acessível (geralmente em `https://localhost:8081`).

## Notas Importantes
- O sistema rodará localmente na máquina do cliente.
- Certifique-se de que a porta `8081` (Web) e a porta da API (geralmente `4000`) estejam livres.
- Para parar o sistema, basta fechar a janela do terminal que se abriu.
