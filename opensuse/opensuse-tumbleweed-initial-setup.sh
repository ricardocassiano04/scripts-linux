#!/bin/bash
#
# Autor: Ricardo Cassiano
#
# Configuração inicial do OpenSUSE Tumbleweed
#
# Essa configuração é a que uso no meu dia-a-dia.
# Fique à vontade para modificar segundos suas necessidades

echo "Script de configuração inicial do OpenSUSE Tumbleweed"

# Cria um alias chamado atualizar para upgrade dos pacotes

touch $HOME/.alias

echo "alias atualizar='sudo zypper dup --allow-vendor-change'" >> $HOME/.alias



# Adiciona repositórios

sudo zypper addrepo http://dl.google.com/linux/chrome/rpm/stable/x86_64 Google-Chrome

sudo rpm --import https://dl.google.com/linux/linux_signing_key.pub

sudo zypper ar https://download.videolan.org/SuSE/Tumbleweed VLC
sudo zypper mr -r VLC


# Atualiza os repositórios

sudo zypper --gpg-auto-import-keys refresh

# Instala as atualizações

sudo zypper -n dup --allow-vendor-change


# Instalar e configurar flatpak
# https://flatpak.org/setup/openSUSE

sudo zypper -n install flatpak flatpak-remote-flathub

flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo


# Instala alguns pacotes essenciais

sudo zypper in \
google-chrome-stable \
noto-sans-fonts \
noto-sans-mono-fonts \
mpv  \
qalculate-qt \
kernel-longterm \
bibletime \
gimp  \
git  git-doc \
neovim  \
meld \
flameshot \
tmux \
ptyxis \
geany geany-plugins \
ksnip


echo "Execução terminada! Reinicie o seu computador"











