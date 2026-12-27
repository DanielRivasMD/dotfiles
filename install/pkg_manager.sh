#!/usr/bin/env bash
####################################################################################################
# Package manager installs (brew / apt / snap / flatpak) + npm globals
####################################################################################################

os="$(uname -s)"

case "$os" in
  Darwin)
    echo "Detected macOS – using Homebrew"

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
      docker # CLI only — no daemon (Docker Desktop / Colima / OrbStack)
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
      slack
      telegram
      the-unarchiver
      transmission
      vlc
      whatsapp
      xquartz
      zoom
    )

    for cask in "${install_casks[@]}"; do
      echo "Installing cask: ${cask}"
      brew install --cask "${cask}"
    done
    ;;

  Linux)
    if grep -qi ubuntu /etc/os-release; then
      echo "Detected Ubuntu – using apt / flatpak"

      ####################################################################################################
      # Packages
      ####################################################################################################

      install_packages=(
        bat
        fzf
        gh
        llvm
        micro
        mysql-server
        nodejs
        npm
        postgresql
        sqlite3
      )

      echo "Updating package lists..."
      sudo apt update

      for pkg in "${install_packages[@]}"; do
        echo "Installing package: ${pkg}"
        sudo apt install -y "$pkg"
      done

      sudo snap install btop
      sudo snap install ghostty --classic
      sudo snap install marksman

      # Git Credential Manager
      wget https://github.com/git-ecosystem/git-credential-manager/releases/download/v2.6.1/gcm-linux_amd64.2.6.1.deb -O /tmp/gcm.deb
      sudo dpkg -i /tmp/gcm.deb
      rm /tmp/gcm.deb

      sudo apt install -y libsecret-1-0 libsecret-1-dev gnome-keyring pass gnupg2
      git config --global credential.credentialStore secretservice

      # Clojure CLI
      sudo apt install -y bash curl rlwrap openjdk-17-jdk unzip

      curl -L -o /tmp/linux-install.sh https://github.com/clojure/brew-install/releases/latest/download/linux-install.sh
      chmod +x /tmp/linux-install.sh
      sudo /tmp/linux-install.sh
      rm /tmp/linux-install.sh

      # Clojure LSP
      localBin="${HOME}/.local/bin"
      mkdir -p "$localBin"
      wget -O /tmp/clojure-lsp.zip https://github.com/clojure-lsp/clojure-lsp/releases/latest/download/clojure-lsp-native-linux-amd64.zip
      unzip -o /tmp/clojure-lsp.zip -d "$localBin"
      chmod +x "$localBin/clojure-lsp"
      rm /tmp/clojure-lsp.zip

      sudo apt install shfmt
      sudo apt install solaar
      sudo apt install texlive-xetex
      sudo apt install copyq

      ####################################################################################################
      # Flatpak apps
      ####################################################################################################

      sudo apt install -y flatpak gnome-software-plugin-flatpak
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

      sudo apt install -y alacritty

      flatpak install -y flathub com.dropbox.Client
      flatpak install -y flathub org.inkscape.Inkscape
      flatpak install -y flathub com.slack.Slack
      flatpak install -y flathub org.videolan.VLC

      sudo apt install -y fonts-hack-ttf

      sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
      sudo curl -fsSLo /etc/apt/sources.list.d/brave-browser-release.sources https://brave-browser-apt-release.s3.brave.com/brave-browser.sources
      sudo apt install brave-browser
    fi
    ;;
  *)
    echo "Unsupported OS: $os" >&2
    exit 1
    ;;
esac

####################################################################################################
# npm globals — run after node is installed (macOS: brew; Linux: apt)
####################################################################################################

if command -v npm >/dev/null; then
  npm install -g awk-language-server
  npm install -g bash-language-server
  npm install -g prettier
  npm install -g yaml-language-server
else
  echo "npm not found — skipping npm globals. Install node/npm first, then re-run this section." >&2
fi

####################################################################################################
