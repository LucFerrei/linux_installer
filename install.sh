#!/bin/bash

read -p "Input your distro: (arch/ubuntu/fedora) " distro

install_packs() {
  echo "Updating packages"

  sudo pacman -Syu --noconfirm
  yay -Syu --noconfirm

  if [[ "$1" == "arch" && "$2" == "hyprland" ]]; then
    cat "./packs/.pacman-arch-hyprland.txt" | while read pack; do
      sudo pacman -S --noconfirm "$pack"
    done

    cat "./packs/.yay-arch-hyprland.txt" | while read pack; do
      yay -S --noconfirm "$pack"
    done
  fi
}
install_dotfiles() {
  echo "----DOTFILES INSTALLING----"

  clone_n_create_dir() {
    echo "creating dotfiles directory"
    echo "Your dotfiles dir's gonna be deleted"
    if [[ -e "$HOME/dotfiles" ]]; then
      rm -rf "$HOME/dotfiles"
    fi
    git clone "$1" "$HOME/dotfiles"
    return 0
  }

  if [[ "$env" == "hyprland" ]]; then
    echo "downloading hyprland dotfiles"
    clone_n_create_dir "$HYPRLAND_REPO"

  else
    echo "downloading standard dotfiles"
    clone_n_create_dir "$STANDARD_REPO"

  fi

}
if [[ "$distro" == "arch" ]]; then
  echo "You're using Arch!"
  read -p "What environment do you want to use? (hyprland/kde/gnome) " env

  HYPRLAND_REPO="https://github.com/LucFerrei/dotfiles-hyprland.git"
  install_packs "$distro" "$env"
  install_dotfiles
  echo "Installing dotfiles"
  chmod +x "$HOME/dotfiles/install.sh"
  "$HOME/dotfiles/install.sh"
fi
