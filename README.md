# dotfiles

my mac configs. zsh, vim, tmux, git. mostly stolen from people on the internet over the years.

```
git clone https://github.com/liamwalsh-dev/dotfiles ~/.dotfiles
cd ~/.dotfiles
bash install.sh
```

install.sh symlinks things into `$HOME` and backs up anything it would clobber to `~/.dotfiles.bak/`.

## what's here

- `zshrc` — prompt, aliases, swift/xcode shortcuts, brew on path
- `vimrc` — minimal, used mostly for commit messages
- `tmux.conf` — prefix C-a, vi keys
- `gitconfig` — user + a few aliases
- `install.sh` — symlink everything

## machine-local stuff

put anything you don't want in the repo into `~/.zshrc.local` — it's sourced at the end.

mac only. tested on sequoia (apple silicon).
