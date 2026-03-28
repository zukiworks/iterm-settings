#!/bin/bash

echo "Starting iTerm Setup..."

# 1. Check for Homebrew (The Mac Package Manager)
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Add brew to path for the current session
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "Homebrew already installed."
fi

# 2. Install iTerm2
if [ ! -d "/Applications/iTerm.app" ]; then
    echo "Installing iTerm2..."
    brew install --cask iterm2
else
    echo "iTerm2 already installed."
fi

# 3. Install JetBrains Mono Font
echo "Installing JetBrains Mono..."
brew install --cask font-jetbrains-mono

# 4. Sync Settings from this Repo
REPO_DIR="$( cd "$( dirname "${BASH_SOURCE}" )" && pwd )"

# Ensure the .plist exists in the repo before trying to link it
if [ -f "$REPO_DIR/com.googlecode.iterm2.plist" ]; then
    echo "⚙Linking iTerm2 preferences from $REPO_DIR"

    # Point iTerm2 to the repo folder
    defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$REPO_DIR"
    defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true

    # Optional: Prevent iTerm2 from asking to 'save to folder' on quit
    defaults write com.googlecode.iterm2 "NoSyncNeverRemindPrefsChangesLostForFile" -bool true
else
    echo "Warning: com.googlecode.iterm2.plist not found in repo!"
    echo "Make sure to export your settings to this folder first."
fi

echo "-_- All done! Open iTerm2 to enjoy TokyoNight + System Monitoring."