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

If `cp` says the file does not exist, the theme was probably installed by name from the
Theme Marketplace plugin, which only downloads colors and wallpapers. Switch to another
theme, then remove this one and install it by its address:

```bash
omarchy theme remove kobe-harbor
omarchy theme install https://github.com/usutani/omarchy-kobe-harbor-theme.git
```

- This lets Neovim run Lua from this theme, including future updates to it. The files
  that switch it on and define the colors are [`extras/lazyvim.lua`](extras/lazyvim.lua) and
  [`colors/kobe-harbor.lua`](colors/kobe-harbor.lua); the status line colors are in `lua/`.
- It only applies while Kobe Harbor is the active theme; other themes keep their own colors.
- It is written for the LazyVim setup that ships with Omarchy.
- To undo it, delete `~/.config/nvim/lua/plugins/kobe-harbor.lua`.

## License and credits

Code and configuration are under the [MIT License](LICENSE). It does not cover the
photographs, which have their own licenses.

### Photographs

All photographs come from Wikimedia Commons and were re-encoded as JPEG.
Those wider than 3840 px were scaled down. No other changes were made.

| File | Title | Author | License |
|---|---|---|---|
| `backgrounds/1-port-tower.jpg` | [20190901 Kobe harbor-1](https://commons.wikimedia.org/wiki/File:20190901_Kobe_harbor-1.jpg) | Balon Greyjoy | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| `backgrounds/2-mount-maya.jpg` | [Mount Maya beside Kobe](https://commons.wikimedia.org/wiki/File:Mount_Maya_beside_Kobe.jpg) | Benlisquare | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) |
| `backgrounds/3-meriken-park.jpg` | [Kobe Meriken Park (daytime)](https://commons.wikimedia.org/wiki/File:Kobe_Meriken_Park_(daytime).JPG) | Mocchy | Public domain |
| `backgrounds/4-kobe-airport.jpg` | [Kobe Airport viewed from Mount Maya](https://commons.wikimedia.org/wiki/File:Kobe_Airport_viewed_from_Mount_Maya.jpg) | Benlisquare | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) |
| `backgrounds/5-akashi-kaikyo-bridge.jpg` | [Akashi kaikyo bridge](https://commons.wikimedia.org/wiki/File:Akashi_kaikyo_bridge.jpg) | VKaeru | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) |

The re-encoded versions of the CC BY-SA photographs are shared under the same license as
each original.

### Code and colors

- The colors in `colors/kobe-harbor.lua` are taken from Visual Studio Code's "Light Modern"
  theme, Copyright (c) Microsoft Corporation, [MIT License](https://github.com/microsoft/vscode/blob/main/LICENSE.txt).
- `preview.png` and `extras/lazyvim.png` show source code from [Campfire](https://github.com/basecamp/once-campfire),
  Copyright (c) 37signals, LLC, [MIT License](https://github.com/basecamp/once-campfire/blob/main/MIT-LICENSE).
