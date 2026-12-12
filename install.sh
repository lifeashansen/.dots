#!/usr/bin/env bash

username="hansen"

declare -a core_packages=(
    "neovim"
    "tree-sitter-cli"
    "alacritty"
    "bat"
    "tmux"
    "zsh"
    "htop"
    "direnv"
    "zoxide"
    "easyeffects"
    "fzf"
    "github-cli"
    "ripgrep"
    "kdeconnect"
    "zip"
    "unzip"
    "jq"
    "stow"
    "man-db"
    "man-pages"
    "net-tools"
    "paru"
    "power-profiles-daemon"
    "ttf-iosevka-nerd"
    "wl-clipboard"
)

declare -a user_packages=(
    "okular"
    "evince"
    "maven"
    "gradle"
    "zed"
    "android-tools"
    "ddcutil"
    "lorem"
    "filelight"
    "nodejs"
    "obs-studio"
    "haruna"
    "yt-dlp"
    "typescript"
    "tldr"
    "telegram-desktop"
    "vesktop-bin"
    "uv"
    "qemu-full"
    "virt-manager"
    "postgresql"
    "pnpm"
    "npm"
    "freedownloadmanager"
    "docker"
    "docker-compose"
    "docker-buildx"
    "minikube"
    "helm"
    "kubectl"
    "kubeadm"
    "kubelet"
    "ansible"
    "terraform"
    "go"
    "gopls"
    "rustup"
    "aws-cli-v2"
    "azure-cli"
    "cloudflare-warp-bin"
    "cmake"
    "make"
    "drawio-desktop"
    "pear-desktop"
    "shfmt"

)

declare -a user_packages_aur=(
    "ttf-ms-fonts"
    "spotify"
    "insomnia-bin"
    "visual-studio-code-bin"
    "onlyoffice-bin"
)

declare -a groups=("docker" "libvirt" "kvm")

declare -a user_services=("warp-taskbar")
declare -a system_services=("docker" "warp-svc")

function install_core_packages() {
    echo "Installing core packages"
    sudo pacman -S --needed --noconfirm "${core_packages[@]}"
}

function install_user_packages() {
    echo "Installing user packages"
    sudo pacman -S --needed --noconfirm "${user_packages[@]}"
}

function install_aur_packages() {
    echo "Installing aur packages"
    paru -S --needed --skipreview "${user_packages_aur[@]}"
}

function add_groups() {
    echo "Adding user to groups"
    for group in "${groups[@]}"; do
        sudo usermod -aG "$group" "$username"
    done
}

function enable_user_services() {
    echo "Enabling user services"
    for user_service in "${user_services[@]}"; do
        systemctl --user enable --now "$user_service"
    done
}

function enable_system_services() {
    echo "Enabling system services"
    for system_service in "${system_services[@]}"; do
        sudo systemctl enable --now "$system_service"
    done
}

function sync_dotfiles() {
    #TODO: Stow dotfiles
    echo "Syncing dotfiles"
}

function install_homebrew() {
    echo "Installing homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
}

install_core_packages
install_user_packages
# install_aur_packages
enable_system_services
enable_user_services
add_groups
sync_dotfiles
install_homebrew
