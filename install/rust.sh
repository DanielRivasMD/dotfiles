####################################################################################################
# Cargo setup + Rust crates
####################################################################################################

# Add dependency via cargo-edit (run `cargo add <crate>` in projects)
cargo add ratatui

# Atuin (shell history)
curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh -s -- --non-interactive

# Deno & deployctl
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
  "eva"                                                                           # REPL calculator
  "eza"                                                                           # modern `ls` replacement
  "fd-find"                                                                       # fast file finder
  "flamegraph"                                                                    # profiling visualizer
  "gifski"                                                                        # GIF encoder
  "git-delta"                                                                     # improved diff viewer
  "hexyl"                                                                         # hex viewer
  "hgrep"                                                                         # syntax-aware grep
  "himalaya"                                                                      # terminal email client
  "htmlq"                                                                         # HTML query tool
  "hyperfine"                                                                     # command benchmarker
  "jiggy"                                                                         # interactive CLI helper
  "jless --locked"                                                                # JSON pager
  "jnv"                                                                           # JSON converter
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
  "sd"                                                                            # find & replace
  "serpl"                                                                         # interactive replace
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
  "wasm-pack"                                                                     # wasm builder
  "watchexec-cli --locked"                                                        # watch & run commands
  "wordcrab"                                                                      # dictionary CLI
  "xan --locked"                                                                  # CSV magician
  "xcp"                                                                           # parallel copy
  "yazi-build --locked"                                                           # Yazi build tool
  "yazi-cli --locked"                                                             # Yazi CLI
  "yazi-fm --locked"                                                              # Yazi file manager core
  "zoxide --locked"                                                               # smarter `cd` with frequency
)

####################################################################################################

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
