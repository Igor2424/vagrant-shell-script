#!/bin/bash

# ============================================================
# provision.sh — Script de Provisionamento da VM
# Projeto: vagrant-shell-script
# Autor: Igor
# ============================================================

echo "========================================"
echo " Iniciando provisionamento da VM..."
echo "========================================"

# Atualiza a lista de pacotes
echo "[1/3] Atualizando lista de pacotes..."
apt-get update -y

# Instala os pacotes necessários
echo "[2/3] Instalando pacotes..."
apt-get install -y \
  vim \
  curl \
  telnet \
  unzip \
  wget \
  net-tools \
  htop \
  nmap

# Cria o novo usuário (sem senha)
echo "[3/3] Criando usuário 'igor'..."
if id "igor" &>/dev/null; then
  echo "  → Usuário 'igor' já existe. Pulando criação."
else
  useradd -m -s /bin/bash igor
  echo "  → Usuário 'igor' criado com sucesso!"
fi

echo "========================================"
echo " Provisionamento concluído com sucesso!"
echo "========================================"
