# Kobe Harbor

A light [Omarchy](https://omarchy.org) theme inspired by the port city of Kobe, Japan:
white harbor architecture, port blue, the red of Kobe Port Tower and the green of the
Rokko mountains.

![Kobe Harbor with Neovim, a terminal and btop open](preview.png)

## Install

```bash
omarchy theme install https://github.com/usutani/omarchy-kobe-harbor-theme.git
```

This downloads the theme and applies it. To switch back to it later:

```bash
omarchy theme set "Kobe Harbor"
```

To update it, pull the latest version and apply it again:

```bash
omarchy theme update
omarchy theme set "Kobe Harbor"
```

## LazyVim (optional)

Out of the box, Neovim gets colors that Omarchy generates from this theme's palette.
The theme also includes a colorscheme that follows VS Code's built-in **Light Modern**.
Omarchy does not load Lua from installed themes, so it has to be enabled by hand, once:

```bash
cp ~/.config/omarchy/themes/kobe-harbor/extras/lazyvim.lua ~/.config/nvim/lua/plugins/kobe-harbor.lua
```

Then restart Neovim.

![Neovim with the Light Modern colorscheme enabled](extras/lazyvim.png)

- This lets Neovim run Lua from this theme, including future updates to it. The files
  that switch it on and define the colors are [`extras/lazyvim.lua`](extras/lazyvim.lua) and
  [`colors/kobe-harbor.lua`](colors/kobe-harbor.lua); the status line colors are in `lua/`.
- It only applies while Kobe Harbor is the active theme; other themes keep their own colors.
- It is written for the LazyVim setup that ships with Omarchy.
- To undo it, delete `~/.config/nvim/lua/plugins/kobe-harbor.lua`.

## License

Code and configuration: [MIT](LICENSE). The photographs have their own licenses, see
[CREDITS.md](CREDITS.md).
