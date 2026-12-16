# mlso-theme

A dark, medium-contrast theme for Emacs with warm colors.

## Screenshot

![demo](images/demo.png)

## Features

- Dark background with carefully balanced warm color palette
- Medium contrast for comfortable extended use
- Supports graphical Emacs and terminals that report at least 256 colors
- Requires Emacs 24 or later

## Installation

### Manual

Clone this repository and add its directory to Emacs's theme search path:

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

### Terminal and daemon sessions

Use the same configuration in graphical Emacs, terminal Emacs, and daemon
sessions. Each frame picks the theme's palette according to its own display.
Emacs approximates the palette on 256-color terminals. On terminals with
fewer colors, MLSO leaves Emacs's face defaults unchanged.

## Supported Modes

The theme includes custom faces for the following:

- Company (auto-completion)
- Dired (file manager)
- Eshell (shell)
- Flycheck and built-in Flymake (syntax and diagnostic highlighting)
- Ido (interactive completion)
- Magit (Git interface)
- Which-Key (key binding hints)
- Show-paren (parenthesis matching)
- Line numbers
- Term (terminal emulator)

Flymake errors, warnings, and notes use MLSO's severity colors in the
buffer and, where supported by the installed Flymake version, in the fringe
and diagnostic summaries.

## Tests

Run the regression tests from the repository root using built-in ERT:

```sh
emacs -Q --batch -l test/mlso-theme-test.el -f ert-run-tests-batch-and-exit
```

There are no external package or network requirements for the tests.

## License

This project is licensed under GPL-3.0-or-later. See [LICENSE](LICENSE).
