# TokyoForest (Everforest Calibrated to TokyoNight Storm)

Custom OKLCH-calibrated overrides for `sainnhe/everforest` in `~/.config/nvim/lua/config/plugins/colors.lua` (with foreground preservation in `~/.config/nvim/lua/config/plugins/bufferline.lua`).

## Core Design
1. **Monochromatic 163° Spruce Spine**: Rotates `tokyonight-storm`'s 274° indigo spine to 163° deep spruce while matching its perceptual Lightness ($L$) and Chroma ($C$) steps (`bg_dim` $\rightarrow$ `ActiveWindow` $\rightarrow$ `bg0` $\rightarrow$ `CursorLine` $\rightarrow$ `LineNr` $\rightarrow$ `Comment` $\rightarrow$ `Brackets` $\rightarrow$ `fg`).
2. **TokyoNight Semantic Mapping**: Replaces Everforest's default red keywords and orange operators with TokyoNight's syntax hierarchy (dusk-pine/heather keywords, cool mist operators, canopy-jade functions, mint-eucalyptus properties, leaf-green strings, glacial-teal types, amber parameters, and terracotta constants).
3. **Window Dimming Fix**: Preserves `fg = normal_hl.fg` on `ActiveWindow` and `InactiveWindow` in `bufferline.lua` and removes the `{ bg = "none" }` wipe on `Normal`/`NormalFloat`.

## Palette & Token Map

| Role | Group / Token | Hex | OKLCH ($L, C, H$) | TokyoNight Storm Equivalent |
| :--- | :--- | :--- | :--- | :--- |
| **Float / Dim BG** | `bg_dim` / `NormalFloat` | `#131e19` | $0.223,\ 0.019,\ 165^\circ$ | `bg_dark1` (`#1b1e2d`, $L=0.239$) |
| **Active Window BG** | `ActiveWindow` (`0.85 * bg0`) | `#17241e` | $0.246,\ 0.021,\ 164^\circ$ | `bg_dark` (`#1f2335`, $L=0.261$) |
| **Base / Inactive BG**| `bg0` / `Normal` | `#1c2b24` | $0.273,\ 0.024,\ 164^\circ$ | `bg` (`#24283b`, $L=0.282$) |
| **CursorLine** | `bg1` / `CursorLine` | `#22342b` | $0.306,\ 0.029,\ 162^\circ$ | `bg_highlight` (`#292e42`, $L=0.306$) |
| **Gutter / LineNr** | `bg4` / `grey0` / `LineNr` | `#334f42` | $0.401,\ 0.040,\ 164^\circ$ | `fg_gutter` (`#3b4261`, $L=0.387$) |
| **Comments** | `bg5` / `grey1` / `Comment` | `#4c7361` | $0.521,\ 0.053,\ 164^\circ$ | `comment` (`#565f89`, $L=0.496$) |
| **Brackets `() {}`** | `grey2` / `@punctuation.bracket`| `#9ab8a9` | $0.756,\ 0.039,\ 164^\circ$ | `fg_dark` (`#a9b1d6`, $L=0.767$) |
| **Text / Variables** | `fg` / `@variable` | `#bed6c9` | $0.855,\ 0.031,\ 162^\circ$ | `fg` (`#c0caf5`, $L=0.846$) |
| **Functions** | `blue` / `@function` | `#6db596` | $0.717,\ 0.086,\ 165^\circ$ | `blue` (`#7aa2f7`, $L=0.719$) |
| **Properties / Fields**| `aqua` / `@property` | `#6dd1b8` | $0.793,\ 0.102,\ 175^\circ$ | `green1` (`#73daca`, $L=0.822$) |
| **Strings** | `green` / `@string` | `#98c973` | $0.788,\ 0.116,\ 135^\circ$ | `green` (`#9ece6a`, $L=0.795$) |
| **Types / Builtin Fn**| `@type` / `@function.builtin` | `#56bdbf` | $0.739,\ 0.095,\ 197^\circ$ | `blue1` (`#2ac3de`, $L=0.754$) |
| **Operators / Delim** | `@operator` / `Delimiter` | `#8bd1cc` | $0.813,\ 0.071,\ 190^\circ$ | `blue5` (`#89ddff`, $L=0.856$) |
| **Keywords** | `@keyword` / `Include` | `#659ea8` | $0.664,\ 0.061,\ 210^\circ$ | `purple` (`#9d7cd8`, $L=0.655$) |
| **Control / Fn Kw** | `purple` / `@keyword.function`| `#b592c9` | $0.711,\ 0.087,\ 313^\circ$ | `magenta` (`#bb9af7`, $L=0.751$) |
| **Parameters** | `yellow` / `@variable.parameter`| `#dfb06a`| $0.785,\ 0.104,\ 76^\circ$ | `yellow` (`#e0af68`, $L=0.784$) |
| **Constants / Numbers**| `orange` / `@constant` / `@number`| `#eb9b67`| $0.759,\ 0.118,\ 53^\circ$ | `orange` (`#ff9e64`, $L=0.787$) |
| **Builtins / Errors** | `red` / `@variable.builtin` | `#e87888` | $0.704,\ 0.139,\ 12^\circ$ | `red` (`#f7768e`, $L=0.723$) |
