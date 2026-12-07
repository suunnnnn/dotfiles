# dotfiles

My shell and Git setup for Ubuntu (WSL2).

| File | What it does |
| --- | --- |
| `bash/.bash_aliases` | Aliases, a prompt that shows the Git branch, bigger history |
| `git/.gitconfig` | Identity, defaults and Git aliases (`git lg`, `git undo`) |
| `install.sh` | Symlinks everything into `$HOME`, backing up existing files |

## Install on a new machine

```bash
git clone git@github.com:suunnnnn/dotfiles.git ~/code/dotfiles
~/code/dotfiles/install.sh
```
