sudo pacman -Syu --noconfirm

echo "Installing git"

sudo pacman -S git --noconfirm

cd ~/

git clone https://github.com/Invader788/archive

cd archive/Linux

chmod +x install.sh

./install.sh


echo "Brodie was here"