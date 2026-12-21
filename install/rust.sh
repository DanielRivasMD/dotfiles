####################################################################################################
# Cargo Setup
####################################################################################################

# Add dependency via cargo-edit (run `cargo add <crate>` in projects)
cargo add ratatui

# Install Atuin (shell history replacement with sync & search)
curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh -s -- --non-interactive

# Install Deno & Deployctl
curl -fsSL https://deno.land/install.sh | sh -s -- -y
deno install -A jsr:@deno/deployctl --global

####################################################################################################
# Install Rust Binaries
####################################################################################################

CRATES=(
  "--locked --git https://github.com/estin/simple-completion-language-server.git" # completion LSP
  "asciinema --locked --git https://github.com/asciinema/asciinema"               # terminal session recorder
  "agg --git https://github.com/asciinema/agg"                                    # gif generator
  "bacon --locked"                                                                # watch Rust builds & rerun
  "bat --locked"                                                                  # syntax-highlighted `cat`
  "bartib"                                                                        # task time monitor
  "bottom --locked"                                                               # system monitor (like htop)
  "cargo-benchcmp"                                                                # compare benchmark results
  "cargo-binstall"                                                                # fast binary installer for crates
  "cargo-cache"                                                                   # inspect/manage cargo cache
  "cargo-check"                                                                   # fast compilation check
  "cargo-do"                                                                      # cargo task runner
  "cargo-edit"                                                                    # manage dependencies (add/rm)
  "cargo-expand"                                                                  # view macro expansions
  "cargo-geiger"                                                                  # detect unsafe code
  "cargo-license"                                                                 # check licenses of dependencies
  "cargo-make"                                                                    # task automation
  "cargo-modules"                                                                 # analyze module graph
  "cargo-nextest"                                                                 # faster test runner
  "cargo-outdated"                                                                # check outdated dependencies
  "cargo-rdme"                                                                    # generate README from docs
  "cargo-release"                                                                 # release automation
  "cargo-tarpaulin"                                                               # code coverage
  "cargo-update"                                                                  # update installed crates
  "cargo-watch"                                                                   # rerun on source changes
  "copo"                                                                          # terminal color manager
  "ddh --git https://github.com/darakian/ddh"                                     # dedup disk usage analyzer
  "diesel_cli"                                                                    # Diesel ORM CLI
  "du-dust"                                                                       # disk usage analyzer
  "eza"                                                                           # modern `ls` replacement
  "eva"                                                                           # REPL calculator
  "fd-find"                                                                       # fast file finder
  "flamegraph"                                                                    # profiling visualizer
  "gifski"                                                                        # GIF encoder
  "git-delta"                                                                     # improved diff viewer
  "hexyl"                                                                         # hex viewer
  "hgrep"                                                                         # syntax-aware grep
  "htmlq"                                                                         # HTML query tool
  "hyperfine"                                                                     # command benchmarker
  "jnv"                                                                           # JSON converter
  "jiggy"                                                                         # interactive CLI helper
  "jless --locked"                                                                # JSON pager
  "just"                                                                          # task runner
  "just-lsp"                                                                      # just language server
  "kalker"                                                                        # terminal calculator
  "kanata --locked"                                                               # keyboard comfort
  "kdl-lsp"                                                                       # kdl parser
  "kdlfmt"                                                                        # kdl formatter
  "lazycli --locked"                                                              # lazy command UI
  "mdcat"                                                                         # Markdown viewer
  "monolith"                                                                      # save full webpages
  "navi"                                                                          # cheatsheet navigator
  "nomino"                                                                        # batch file renamer
  "onefetch"                                                                      # repo summary tool
  "pastel"                                                                        # terminal colorizer
  "print_key"                                                                     # show key codes
  "procs"                                                                         # process viewer
  "ripgrep"                                                                       # fast grep alternative
  "ripgrep_all --locked"                                                          # search archives & PDFs
  "samesame"                                                                      # fuzzy string matcher
  "serpl"                                                                         # interactive replace
  "sd"                                                                            # find & replace
  "sheldon --locked"                                                              # Zsh plugin manager
  "taplo-cli --locked"                                                            # TOML linter
  "tauri-cli"                                                                     # Tauri CLI
  "tealdeer"                                                                      # tldr client
  "tock"                                                                          # timer utility
  "tokei --git https://github.com/XAMPPRocky/tokei.git"                           # code statistics
  "tre-command"                                                                   # tree command, improved
  "trippy --locked"                                                               # network traceroute tool
  "typos-cli"                                                                     # terminal spelling
  "viu"                                                                           # terminal image viewer
  "watchexec-cli --locked"                                                        # watch & run commands
  "wasm-pack"                                                                     # wasm builder
  "wordcrab"                                                                      # dictionary CLI
  "xan --locked"                                                                  # CSV magician
  "xcp"                                                                           # parallel copy
  "yazi-fm --locked"                                                              # terminal file manager (core)
  "yazi-cli --locked"                                                             # terminal file manager (CLI)
  "zoxide --locked"                                                               # smarter `cd` with frequency
)

####################################################################################################

# Install each crate
for crate in "${CRATES[@]}"; do
  echo "Installing: cargo install ${crate}"

  if eval cargo install "${crate}"; then
    echo "Successfully installed: ${crate%% *}"
  else
    echo "Failed to install: ${crate%% *}"
  fi

  echo ""
done

echo "All installations attempted."

####################################################################################################
