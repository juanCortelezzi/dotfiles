# Dotfiles

This is my dotfiles directory, it contains all my personal configuration of the software that I use
day to day.

I use GNU [stow](https://www.gnu.org/software/stow/) to selectively symlink the configs as I need
them.

## Claude Code and Codex skills

Run these commands from the repo root to install the shared skills for your user account.

```sh
mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills"
stow --target="$HOME/.agents/skills" skills
stow --target="$HOME/.claude/skills" skills
```

Edit the shared skill files under `skills/`. Both clients load skills from those files.
