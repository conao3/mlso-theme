# mlso-theme

A dark, medium-contrast color theme for Emacs with warm tones.

![Demo](images/demo.png)

High-contrast dark themes can cause glare over long sessions, while low-color terminal frames in Emacs daemon setups often mangle 256-color palettes. `mlso-theme` delivers a muted, warm dark palette for Emacs 24+ that activates per-frame on graphical displays and terminals supporting at least 256 colors, leaving low-color terminals on Emacs defaults.

## Quick Start

Clone the repository and load the theme in your Emacs configuration:

```elisp
(add-to-list 'custom-theme-load-path "/path/to/mlso-theme")
(load-theme 'mlso t)
```

With `use-package`:

```elisp
(use-package mlso-theme
  :load-path "/path/to/mlso-theme"
  :config
  (load-theme 'mlso t))
```

## Palette and Display Support

Core palette shades center on warm dark backgrounds (`#0E0D0B` black, `#292723` gray, `#685C50` light-black) paired with soft yellow-white foreground text (`#E1D771`) and balanced red, green, yellow, blue, magenta, cyan, orange, and salmon accents.

Face definitions target `((type graphic) ...)` and `(((min-colors 256)) ...)` separately, making the theme safe for Emacs daemon sessions that mix GUI frames and terminal clients.

## Supported Modes

- Base and `font-lock` faces
- `company`
- `dired`
- `eshell`
- `flycheck` and `flymake` (including fringe and echo/end-of-line diagnostics)
- `ido`
- Line numbers
- `magit`
- `show-paren`
- `term`
- `which-key`

## License

Licensed under the GNU General Public License v3.0 or later (`GPL-3.0-or-later`). See [LICENSE](LICENSE).
