Clone this repo to `~/.config/zsh`.

Create `$HOME/.zshenv`:

```bash
export ZDOTDIR="$HOME/.config/zsh"
[[ -f "$ZDOTDIR/.zshenv" ]] && source "$ZDOTDIR/.zshenv"
```

## Configuration layout

- `environment.zsh`: environment and PATH setup for every zsh process.
- `login.zsh`: login-shell initialization.
- `interactive.zsh`: plugin and interactive-module loading.
- `plugin-manifest.txt`: antidote plugin declarations.
- `modules/`: interactive configuration, named by behavior.

The hidden `.zshenv`, `.zprofile`, and `.zshrc` files are required zsh
entry points and only load the corresponding files above.

History is stored in `${XDG_STATE_HOME:-~/.local/state}/zsh/history`.
Generated plugin and completion data is stored in
`${XDG_CACHE_HOME:-~/.cache}/zsh/`.

## Local secrets

Keep API keys and other machine-local values in `modules/local-secrets.zsh`.
This file is ignored by Git and loaded automatically with the other modules.

```bash
cp modules/local-secrets.example.zsh modules/local-secrets.zsh
chmod 600 modules/local-secrets.zsh
```
