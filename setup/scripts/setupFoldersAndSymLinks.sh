#!/bin/bash

mkdir -p $HOME/Pictures
mkdir -p $HOME/Pictures/Screenshots
mkdir -p $HOME/Videos
mkdir -p $HOME/Videos/ScreenRecordings
mkdir -p $HOME/.config/zed

rm -rf ~/.config/hypr
ln -sf $HOME/workspace/dotfiles/hypr $HOME/.config/
touch $HOME/.config/hypr/conf/font.conf
touch $HOME/.config/hypr/conf/theme.conf

ln -sfn $HOME/workspace/dotfiles/niri $HOME/.config/niri

ln -sfn $HOME/workspace/dotfiles/umbriel $HOME/.config/umbriel

ln -sfn $HOME/workspace/dotfiles/sway $HOME/.config/sway

ln -sf $HOME/workspace/dotfiles/kitty $HOME/.config/

ln -sf $HOME/workspace/dotfiles/nvim $HOME/.config/

ln -sf $HOME/workspace/dotfiles/fastfetch $HOME/.config/

ln -sf $HOME/workspace/dotfiles/yazi $HOME/.config/

ln -sf $HOME/workspace/dotfiles/spotify-player/ $HOME/.config/

ln -sf $HOME/workspace/dotfiles/matugen $HOME/.config/

ln -sf $HOME/workspace/dotfiles/kvantum/Kvantum $HOME/.config/

ln -sf $HOME/workspace/dotfiles/gitui $HOME/.config/

ln -sf $HOME/workspace/dotfiles/zsh/zshrc $HOME/.zshrc

ln -sf $HOME/workspace/dotfiles/zsh/varda.zsh-theme $HOME/.config/oh-my-zsh/themes/

ln -sf $HOME/workspace/dotfiles/zed/keymap.json $HOME/.config/zed/

ln -sf $HOME/workspace/dotfiles/firefox/chrome_reload/autoconfig.js $HOME/.local/share/firefox-nightly/defaults/pref/
ln -sf $HOME/workspace/dotfiles/firefox/chrome_reload/userchrome-reload.cfg $HOME/.local/share/firefox-nightly/
