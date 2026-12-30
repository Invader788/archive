#!/bin/sh

set -e





echo " Updating system..."

sudo pacman -Syu --noconfirm




echo " Installing dependencies..."



sudo pacman -S --needed --noconfirm \
    base-devel \
    git \
    harfbuzz \
    libxinerama \
    libxft \
    xorg-server \
    xorg-xinit \
    neovim \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    feh \
    picom \
    thunar \
    thunar-archive-plugin \
    engrampa \
    p7zip \
    alacritty \
    firefox \
    glib2 \
    adwaita-icon-theme \
    gsettings-desktop-schemas \
    gtk3 \
    gtk4 \
    ttf-martian-mono-nerd

echo "Dependencies installed."




echo " Installing yay..."

if ! command -v yay >/dev/null 2>&1; then

    TEMP_DIR="$(mktemp -d)"

    git clone https://aur.archlinux.org/yay.git "$TEMP_DIR/yay"

    cd "$TEMP_DIR/yay"

    makepkg -si --noconfirm

    cd -

    rm -rf "$TEMP_DIR"

else
    echo "yay is already installed."
fi




echo " Installing Pywal
..."

yay -S --needed --noconfirm python-pywal16

echo "Pywal installed."



echo " Installing dwm..."

if [ -d "dwm" ]; then
    cd dwm
    sudo make clean install
    cd ..
else
    echo "ERROR: dwm directory not found."
    exit 1
fi




echo " Installing dwmblocks..."

if [ -d "dwmblocks" ]; then
    cd dwmblocks
    sudo make clean install
    cd ..
else
    echo "ERROR: dwmblocks directory not found."
    exit 1
fi


#

echo " Installing dmenu..."

if [ -d "dmenu" ]; then
    cd dmenu
    sudo make clean install
    cd ..
else
    echo "ERROR: dmenu directory not found."
    exit 1
fi



echo " Installing configuration files..."

mkdir -p "$HOME/.config"

if [ -d "alacritty" ]; then
    cp -r alacritty "$HOME/.config/"
fi


if [ -d "picom" ]; then
    cp -r picom "$HOME/.config/"
fi

if [ -f "zsh/zshrc" ]; then
    cp zsh/zshrc "$HOME/.zshrc"
fi

if [ -f "xinitrc" ]; then
    cp xinitrc "$HOME/.xinitrc"
fi



mkdir -p "$HOME/.config/wallpapers"

if [ -d "wallpapers" ]; then
    cp -r wallpapers/* "$HOME/.config/wallpapers/"
fi



if command -v zsh >/dev/null 2>&1; then
    if [ "$SHELL" != "$(command -v zsh)" ]; then
        chsh -s "$(command -v zsh)"
    fi
fi


cd ~/

clear
echo "Thank you for Installing InvaderWM!"
echo "Run startx to launch InvaderWM"







  
