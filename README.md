# dotfiles

These are my configs.

## Getting Started

### Components

Special files in the hierarchy:

- **Brewfile**: This is a list of applications for [Homebrew Cask](http://caskroom.io) to install: things like Chrome and 1Password and Adium and stuff. Might want to edit this file before running any initial setup.
- **topic/\*.zsh**: Any files ending in `.zsh` get loaded into your
  environment.
- **topic/install.sh**: Any file named `install.sh` is executed when you run [script/install](script/install). To avoid being loaded automatically, its extension is `.sh`, not `.zsh`.
- **topic/\*.symlink**: Any file ending in `*.symlink` gets symlinked into
  your `$HOME`. This is so you can keep all of those versioned in your dotfiles
  but still keep those autoloaded files in your home directory. These get
  symlinked in when you run [script/bootstrap](script/bootstrap).
- **config/\<path\>**: Files under `config/` are mirrored file-by-file onto the
  matching path under `~/.config/` (e.g. `config/hypr/monitors.lua` ->
  `~/.config/hypr/monitors.lua`), for tools that live under `$XDG_CONFIG_HOME`
  rather than accepting a flat `~/.foo` symlink. Only installed on Omarchy
  Linux. Only files that actually deviate from Omarchy's stock defaults are
  tracked here, so they don't go stale as Omarchy updates its own defaults —
  see `omarchy/` for the rest of the Omarchy-specific setup.

### Setup

- `git clone https://github.com/uncompiled/dotfiles.git ~/.dotfiles`
- `cd ~/.dotfiles`
- `./install && ./bootstrap`

This will symlink the appropriate files in `.dotfiles` to your home directory.
Everything is configured and tweaked within `~/.dotfiles`.

On Omarchy Linux, after bootstrapping, set the theme (not scripted, since
bootstrap shouldn't force a theme change on every run):

```
omarchy theme set tokyo-night
```

### Cross-platform Support

The bootstrap script automatically detects the operating system:
- **macOS**: Installs Homebrew packages using Brewfile
- **Omarchy Linux**: Sets up Omarchy-specific configurations 
- **Ubuntu 26.04 or later**: Installs the Omarchy shell (see below)
- **Generic Linux**, and older Ubuntu releases: Sets up standard Linux configurations

### Omarchy Shell on Ubuntu

The `ubuntu/` topic makes bash on Ubuntu 26.04 look and operate the same as on
Omarchy. It supplies the aliases, functions, prompt, tmux configuration, foot
terminal colors, and the LazyVim configuration for Neovim.

- `./install` installs the tools with apt, adds the mise apt repository, and
  installs JetBrainsMono Nerd Font.
- `./bootstrap` links `~/.bashrc` and the files in `ubuntu/config/`. Ubuntu
  already has a `~/.bashrc`. Select `b` to make a backup of it.
- Open the foot terminal to get the same font and colors as on Omarchy.
- `./bootstrap` also installs the Neovim plugins at the same versions as on
  Omarchy, except `nvim-treesitter`, which must be older for Neovim 0.11.
  If you have a different Neovim configuration, select `b` to make a backup of
  the full `~/.config/nvim` directory, or `s` to keep it and skip this step.
- Put settings for one computer only in `~/.bashrc.local`.

Do not edit the files in `ubuntu/omarchy/` or `ubuntu/config/`. They are copies
from Omarchy. To update them, run `./ubuntu/sync-omarchy` on the Omarchy
computer and commit the changes. Then pull them and run `./bootstrap` on Ubuntu.
It links new files, removes links to deleted files, and updates the Neovim
plugins if their versions changed. To install the plugin versions from the
repository again, run `./ubuntu/setup-nvim`. Omarchy is made by David Heinemeier Hansson and
has an MIT license (`ubuntu/omarchy/LICENSE`).

### Color Scheme

I like [Material Shell](https://github.com/carloscuesta/materialshell).

## Credits

These are based on @holman's [dotfiles](https://github.com/holman/dotfiles.git).
My dotfiles were getting unwieldy and I like the topic-based organization.
