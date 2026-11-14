# dotfiles

This branch of the poly repo contains shared dot files for syncing configuration across multiple machines.

**Available files:**
* [`.bash_aliases`](./.bash_aliases)

## Installation

### Automatic (Recommended)

Run the following command on a new machine:

```shell
curl -fsSL https://raw.githubusercontent.com/frozenfrank/byte-bin/dotfiles/install.sh | bash
```

The install script will:
1. Clone a single branch of the repository into `~/.dotfiles`
2. Add a hook to `~/.bashrc` that auto-updates the repo and loads the aliases in every new session

The installer doesn't touch `~/.bash_profile`. Creating that file stops Bash from reading `~/.profile`, which on Ubuntu is what loads `~/.bashrc` in login shells. Git for Windows creates a `~/.bash_profile` that loads `~/.bashrc` if you don't have one. If you already have a `~/.bash_profile`, make sure it loads `~/.bashrc`:

```shell
[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
```

#### Not using `bash`?

Add the following line to your shell's startup script (`~/.zshrc`, etc.):

```shell
[[ -f ~/.bashrc ]] && . ~/.bashrc
```

### Manual

Copy (or symlink) [`.bash_aliases`](./.bash_aliases) to `~/.bash_aliases`.

To load the aliases into your current session without restarting, run:

```shell
source ~/.bash_aliases
```

Many configurations already include a line in `~/.bash_profile` that automatically imports `~/.bash_aliases` if it exists — in that case, simply restarting your terminal is enough.

For other shells (zsh, ksh, git-bash, etc.), the aliases file may need to be in a different location. You can either move/symlink the file there, or add the following line to your shell's startup script:

```shell
source ~/.bash_aliases
```
