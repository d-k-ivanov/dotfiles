#!/usr/bin/env bash

# Environment
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Script
case $1 in
    # Cases for users that know what to do
    prod)
        echo "PRODUCTION"  > "$DOTFILES_DIR/bash/var.env"
        echo "COMPLEX"     > "$DOTFILES_DIR/bash/var.prompt"
        ;;
    dev)
        echo "DEVELOPMENT" > "$DOTFILES_DIR/bash/var.env"
        echo "COMPLEX"     > "$DOTFILES_DIR/bash/var.prompt"
        ;;
    *)
        #Interactive mode
        echo "=== Welcome to installation of DotFiles server version ==="
        echo "    Please be careful"
        echo "!!! Warninng: some of your current home files echo will be deleted !!!"
        read -r -n 1 -p "    Do you really want to install custom dot-files? (y/[a]): " AMSURE
        [ "$AMSURE" = "y" ] || exit
        echo "" 1>&2

        PS3="   Select the name of environment for this server: "
        ENVS=("PRODUCTION" "DEVELOPMENT" "TEST")
        select ENVRM in "${ENVS[@]}"
        do
            echo "$ENVRM" > "$DOTFILES_DIR/bash/var.env"
            break
        done

        echo ""
        PS3="   Select complexity of bash prompt:"
        PRPTS=("COMPLEX" "SIMPLE")
        select PRPT in "${PRPTS[@]}"
        do
            echo "$PRPT" > "$DOTFILES_DIR/bash/var.prompt"
            break
        done
        ;;
esac

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.config/ghostty"
mkdir -p "$HOME/.config/mc"
mkdir -p "$HOME/.config/onedrive"
mkdir -p "$HOME/.local/bin"

rm -rf "$HOME/.bash_profile"                        2> /dev/null
rm -rf "$HOME/.bash"                                2> /dev/null
rm -rf "$HOME/.bashrc"                              2> /dev/null
rm -rf "$HOME/.condarc"                             2> /dev/null
rm -rf "$HOME/.config/alacritty"                    2> /dev/null
rm -rf "$HOME/.config/chrome-flags.conf"            2> /dev/null
rm -rf "$HOME/.config/cmake"                        2> /dev/null
rm -rf "$HOME/.config/ghostty/config.ghostty"       2> /dev/null
rm -rf "$HOME/.config/k9s"                          2> /dev/null
rm -rf "$HOME/.config/mc/ini"                       2> /dev/null
rm -rf "$HOME/.config/nvim"                         2> /dev/null
rm -rf "$HOME/.config/onedrive/config"              2> /dev/null
rm -rf "$HOME/.config/starship"                     2> /dev/null
rm -rf "$HOME/.gdbinit"                             2> /dev/null
rm -rf "$HOME/.gemrc"                               2> /dev/null
rm -rf "$HOME/.git.d"                               2> /dev/null
rm -rf "$HOME/.gitconfig"                           2> /dev/null
rm -rf "$HOME/.gitmessage"                          2> /dev/null
rm -rf "$HOME/.inputrc"                             2> /dev/null
rm -rf "$HOME/.profile"                             2> /dev/null
rm -rf "$HOME/.tmux.conf"                           2> /dev/null
rm -rf "$HOME/.tmux"                                2> /dev/null
rm -rf "$HOME/.vim"                                 2> /dev/null
rm -rf "$HOME/.vimrc"                               2> /dev/null
rm -rf "$HOME/.xbindkeysrc"                         2> /dev/null

ln -sf "$DOTFILES_DIR/.gitignore-global"             "$HOME/.gitignore-global"
ln -sf "$DOTFILES_DIR/.gitmessage"                   "$HOME/.gitmessage"
ln -sf "$DOTFILES_DIR/bash_profile"                  "$HOME/.bash_profile"
ln -sf "$DOTFILES_DIR/bash_profile"                  "$HOME/.profile"
ln -sf "$DOTFILES_DIR/bash"                          "$HOME/.bash"
ln -sf "$DOTFILES_DIR/bashrc"                        "$HOME/.bashrc"
ln -sf "$DOTFILES_DIR/condarc"                       "$HOME/.condarc"
ln -sf "$DOTFILES_DIR/config/alacritty"              "$HOME/.config/alacritty"
ln -sf "$DOTFILES_DIR/config/chrome-flags.conf"      "$HOME/.config/chrome-flags.conf"
ln -sf "$DOTFILES_DIR/config/cmake"                  "$HOME/.config/cmake"
ln -sf "$DOTFILES_DIR/config/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
ln -sf "$DOTFILES_DIR/config/k9s"                    "$HOME/.config/k9s"
ln -sf "$DOTFILES_DIR/config/mc/ini"                 "$HOME/.config/mc/ini"
ln -sf "$DOTFILES_DIR/config/nvim"                   "$HOME/.config/nvim"
ln -sf "$DOTFILES_DIR/config/onedrive/config"        "$HOME/.config/onedrive/config"
ln -sf "$DOTFILES_DIR/config/starship"               "$HOME/.config/starship"
ln -sf "$DOTFILES_DIR/gemrc"                         "$HOME/.gemrc"
ln -sf "$DOTFILES_DIR/git.d"                         "$HOME/.git.d"
ln -sf "$DOTFILES_DIR/inputrc"                       "$HOME/.inputrc"
ln -sf "$DOTFILES_DIR/tmux.conf"                     "$HOME/.tmux.conf"
ln -sf "$DOTFILES_DIR/tmux"                          "$HOME/.tmux"
ln -sf "$DOTFILES_DIR/vim"                           "$HOME/.vim"
ln -sf "$DOTFILES_DIR/vimrc"                         "$HOME/.vimrc"
# ln -sf "$DOTFILES_DIR/xbindkeysrc"                 "$HOME/.xbindkeysrc"

# Gestures
if [[ `ps -A | grep -E "kded"` ]]
then
    rm -rf "$HOME/.config/libinput-gestures.conf" 2> /dev/null
    ln -sf "$DOTFILES_DIR/config/libinput-gestures-kde.conf" "$HOME/.config/libinput-gestures.conf"
fi

# GDB
# ln -sf "$DOTFILES_DIR/gdb/gdb-dashboard.gdbinit" "$HOME/.gdbinit"
ln -sf "$DOTFILES_DIR/gdb/gdbinit"                 "$HOME/.gdbinit"

if [ -f /proc/version_signature ]
then
    kernel=$(cat /proc/version_signature)
    kernelWSL="Microsoft"
    if [[ "${kernel}" =~ "${kernelWSL}" ]]
    then
        sudo rm -rf "/etc/wsl.conf"               2> /dev/null
        sudo ln -sf "$DOTFILES_DIR/data/wsl.conf" "/etc/wsl.conf"
    fi
fi

platform=`uname`
case $platform in
    Linux )
        mkdir -p "$HOME/.config/powershell"
        rm -rf "$HOME/.config/powershell/Microsoft.PowerShell_profile.ps1"
        echo ". $DOTFILES_DIR/powershell/profile_loader.ps1" > "$HOME/.config/powershell/Microsoft.PowerShell_profile.ps1"

        rm -rf "$HOME/.Xresources"               2> /dev/null
        ln -sf "$DOTFILES_DIR/Xresources"        "$HOME/.Xresources"

        ln -sf "$DOTFILES_DIR/.gitconfig-nix"    "$HOME/.gitconfig"
        ;;
    Darwin )
        ln -sf "$DOTFILES_DIR/.gitconfig-nix"    "$HOME/.gitconfig"
        ;;
    MSYS_NT-10.0 )
        ln -sf "$DOTFILES_DIR/.gitconfig-win"    "$HOME/.gitconfig"
        ;;
esac

touch "$HOME/.localenv"
