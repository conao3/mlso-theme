# mlso-theme

A dark, medium contrast theme for Emacs with warm colors.

## Screenshot

![demo](images/demo.png)

## Features

- Dark background with carefully balanced warm color palette
- Medium contrast for comfortable extended use
- Supports GUI Emacs (graphical display)
- Requires Emacs 24 or later

## Installation

### Manual

Clone this repository and add the directory to your load path:

```elisp
(add-to-list 'custom-theme-load-path "/path/to/mlso-theme")
(load-theme 'mlso t)
```

### use-package

```elisp
(use-package mlso-theme
  :load-path "/path/to/mlso-theme"
  :config
  (load-theme 'mlso t))
```

## Supported Modes

The theme includes custom faces for the following:

- Company (auto-completion)
- Dired (file manager)
- Eshell (shell)
- Flycheck (syntax checking)
- Ido (interactive completion)
- Magit (Git interface)
- Which-Key (key binding hints)
- Show-paren (parenthesis matching)
- Line numbers
- Term (terminal emulator)

## License

This project is licensed under the WTFPL. See the [LICENSE](LICENSE) file for details.
