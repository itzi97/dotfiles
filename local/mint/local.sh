# Mint ThinkPad shell config. Sourced by config/shell/exports.sh.
# Mirror of local/mint/local.fish. Keep the two in step.
export DOTFILES_MACHINE=mint

# conda (miniforge), without `conda init`: that command edits ~/.bashrc, which
# is a symlink into this repo.
[ -r "$HOME/miniforge3/etc/profile.d/conda.sh" ] && . "$HOME/miniforge3/etc/profile.d/conda.sh"
