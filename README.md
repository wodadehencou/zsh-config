clone this repo to ~/.config/zsh

create $HOME/.zshenv 
```bash
export ZDOTDIR="$HOME/.config/zsh"
[[ -f "$ZDOTDIR/.zshenv" ]] && source "$ZDOTDIR/.zshenv"
```

## Local secrets

Keep API keys and other machine-local values in `conf.d/secrets.zsh`.
This file is ignored by Git and loaded automatically with the other
`conf.d` modules.

```bash
cp conf.d/secrets.zsh.example conf.d/secrets.zsh
chmod 600 conf.d/secrets.zsh
```
