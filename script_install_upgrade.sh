#!/bin/bash

# --- Este script automatiza a instalação do Apache e a cópia de uma aplicação web do GitHub ---

echo "---"
echo "Iniciando o provisionamento do servidor web..."
echo "---"

echo "  > Atualizando o sistema e instalando pacotes..."
apt-get update
apt-get upgrade -y
apt-get install apache2 unzip -y

echo "  > Baixando e descompactando os arquivos da aplicação..."
cd /tmp

wget https://github.com/douglasvital/Iac2-linux-fundamentals/main.zip

# Descompacta o arquivo baixado
unzip main.zip

echo "  > Copiando os arquivos para o diretório do Apache..."
cd linux-site-dio-main
cp -R * /var/www/html/

echo "---"
echo "Provisionamento concluído! O servidor web está no ar. 🎉"
echo "---"