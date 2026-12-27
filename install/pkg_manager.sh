#!/usr/bin/env bash
####################################################################################################
# Package manager installs brew + npm globals
####################################################################################################

####################################################################################################
# Formulae
####################################################################################################

install_formulae=(
  bat
  bat-extras
  btop
  cljfmt
  clojure
  cmake
  coreutils
  docker
  dotnet
  fastfetch
  ffmpeg
  fzf
  gh
  helix
  llvm
  marksman
  micro
  mysql
  node
  nushell
  ollama
  openjdk
  pass
  pgformatter
  postgresql@19
  sqlite
  starship
  tailscale
  tree
  wget
  zprint
)

for formula in "${install_formulae[@]}"; do
  echo "Installing formula: ${formula}"
  brew install "${formula}"
done

# Taps
brew install clojure-lsp/brew/clojure-lsp-native
brew install yqrashawn/goku/goku

####################################################################################################
# Casks
####################################################################################################

install_casks=(
  alacritty
  alfred
  appcleaner
  brave-browser
  dropbox
  espanso
  font-hack-nerd-font
  git-credential-manager
  google-drive
  karabiner-elements
  logi-options+
  nordvpn
  rectangle
  rig
  skim
  the-unarchiver
  transmission
  vlc
  xquartz
)

for cask in "${install_casks[@]}"; do
  echo "Installing cask: ${cask}"
  brew install --cask "${cask}"
done

####################################################################################################
# npm globals - run after node is installed
####################################################################################################

if command -v npm >/dev/null; then
  npm install -g awk-language-server
  npm install -g bash-language-server
  npm install -g prettier
  npm install -g yaml-language-server
else
  echo "npm not found - skipping npm globals. Install node/npm first, then re-run this section." >&2
fi

####################################################################################################
