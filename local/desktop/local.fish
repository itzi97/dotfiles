# Desktop-only fish config. Sourced by config/fish/config.fish.
# Mirror of local/desktop/local.sh — keep the two in step.
set -gx DOTFILES_MACHINE desktop

# --- desktop toolchains (carried over 2026-12-03) ---------------------------
# These lived in the hand-written ~/.config/fish/config.fish that predates
# this repo on the desktop. Moved here, not into the shared config, because
# none of them exist on the ThinkPad. Dropped on the way: the
# `source /usr/share/cachyos-fish-config/cachyos-config.fish` line, the eza
# alias and the empty fish_greeting — the shared config.fish now owns the
# prompt, aliases and greeting, and CachyOS's file would fight it.
fish_add_path -g "$HOME/.npm-global/bin"
fish_add_path -g "$HOME/.opencode/bin"

set -gx PNPM_HOME "$HOME/.local/share/pnpm"
fish_add_path -g "$PNPM_HOME"

set -gx BUN_INSTALL "$HOME/.bun"
fish_add_path -g "$BUN_INSTALL/bin"

if status is-interactive
    # direnv — per-project environments (the Java setup relies on it).
    command -q direnv; and direnv hook fish | source

    test -f "$HOME/.openclaw/completions/openclaw.fish"
    and source "$HOME/.openclaw/completions/openclaw.fish"

    # conda (miniforge). Hand-copied from `conda init fish`, with $HOME instead
    # of the literal home path because this repo is public.
    #
    # TRAP: `conda init` writes to ~/.config/fish/config.fish, which is now a
    # symlink into this repo — re-running it edits the SHARED config. Don't.
    #
    # TRAP 2: if conda auto-activates `base`, its python3 shadows /usr/bin's,
    # and bootstrap.sh fails with "python3 PyYAML is required by dotbot" even
    # though python-yaml is installed. Found 2026-12-03, first desktop run.
    # Fix lives in ~/.condarc:  conda config --set auto_activate_base false
    if test -f "$HOME/miniforge3/bin/conda"
        eval "$HOME/miniforge3/bin/conda" "shell.fish" "hook" $argv | source
    end
end
