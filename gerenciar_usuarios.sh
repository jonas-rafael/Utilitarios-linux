#!/bin/bash

# =================================================================
# SCRIPT DE GESTÃO DE USUÁRIOS E PERMISSÕES - CAPITÃO LINUX
# =================================================================

# Verificar se o usuário é root
if [[ $EUID -ne 0 ]]; then
   echo "Erro: Este script precisa ser executado como root (sudo)."
   exit 1
fi

echo "--- Painel de Comando do Capitão Linux ---"
echo "1) Criar Novo Usuário"
echo "2) Remover Usuário"
echo "3) Adicionar Usuário ao Grupo SUDO"
echo "4) Ajustar Permissões de Pasta (Owner e Chmod)"
echo "5) Listar Usuários Comuns"
echo "6) Sair"
read -p "Escolha uma opção: " opcao

case $opcao in
    1)
        read -p "Nome do usuário: " username
        if id "$username" &>/dev/null; then
            echo "Usuário já existe!"
        else
            useradd -m -s /bin/bash "$username"
            passwd "$username"
            echo " Usuário $username criado com sucesso!"
        fi
        ;;
    2)
        read -p "Nome do usuário para REMOVER: " username
        userdel -r "$username"
        echo "🗑️Usuário e diretório home removidos."
        ;;
    3)
        read -p "Nome do usuário para dar SUDO: " username
        usermod -aG sudo "$username"
        echo " $username agora tem poderes de super-usuário."
        ;;
    4)
        read -p "Caminho da pasta/arquivo: " caminho
        read -p "Novo dono (usuário): " dono
        read -p "Permissão Octal (ex: 755, 700): " permissao
        
        if [ -e "$caminho" ]; then
            chown -R "$dono":"$dono" "$caminho"
            chmod -R "$permissao" "$caminho"
            echo " Permissões aplicadas com sucesso em $caminho."
        else
            echo " Caminho não encontrado!"
        fi
        ;;
    5)
        echo "--- Usuários no Sistema (UID >= 1000) ---"
        cut -d: -f1,3 /etc/passwd | egrep ':[1-9][0-9]{3}$|:1000$'
        ;;
    6)
        echo "Saindo... Até a próxima, recruta!"
        exit 0
        ;;
    *)
        echo "Opção inválida."
        ;;
esac
