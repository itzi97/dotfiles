# Mint ThinkPad fish config. Sourced by config/fish/config.fish.
# Mirror of local/mint/local.sh. Keep the two in step.
set -gx DOTFILES_MACHINE mint

# conda (miniforge). Do NOT run `conda init fish`: it edits
# ~/.config/fish/config.fish, which is a symlink into this repo.
if status is-interactive; and test -x "$HOME/miniforge3/bin/conda"
    "$HOME/miniforge3/bin/conda" shell.fish hook | source
end
