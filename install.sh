#!/bin/bash

echo "Installing JetBrains Mono..."
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono

REPO_DIR="$( cd "$( dirname "${BASH_SOURCE}" )" && pwd )"

echo "Pointing iTerm2 to settings in: $REPO_DIR"
defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$REPO_DIR"
defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true


echo "Setup complete! Restart iTerm2 to see TokyoNight + Status Bar."
