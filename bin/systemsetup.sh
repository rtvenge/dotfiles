#!/bin/bash

# Install command line tools
xcode-select --install

#homebrew
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"

# `brew leaves > ~/devroot/dotfiles/brew/leaves.txt` to update file
xargs brew install <~/devroot/dotfiles/brew/leaves.txt

#nvm
curl https://raw.githubusercontent.com/creationix/nvm/v0.18.0/install.sh | bash

#symlink from dotfiles directory (.stow-local-ignore lists what stays out of ~)
stow -d "$HOME/devroot/dotfiles" -t "$HOME" .
# espanso's config lives outside ~ mirroring on macOS, so it's linked by hand
if [ "$(uname)" = Darwin ]; then
  mkdir -p "$HOME/Library/Preferences"
  ln -sfn "$HOME/devroot/dotfiles/espanso" "$HOME/Library/Preferences/espanso"
fi
# One AGENTS.md for every coding agent; Pi's link is committed under .pi/agent
for dest in .claude/CLAUDE.md .codex/AGENTS.md .config/opencode/AGENTS.md .copilot/copilot-instructions.md; do
  mkdir -p "$HOME/$(dirname "$dest")"
  ln -sfn "$HOME/devroot/dotfiles/agents/AGENTS.md" "$HOME/$dest"
done

# zsh plugins (zsh/plugins.txt) load with antidote, which brew/leaves.txt installs
# on macOS. Elsewhere, clone it.
if ! command -v brew >/dev/null 2>&1; then
  git clone --depth=1 https://github.com/mattmc3/antidote.git "$HOME/.antidote"
fi
