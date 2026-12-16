;;; mlso-theme.el --- A dark, medium contrast theme -*- lexical-binding: t; -*-

;; Author: github.com/Mulling
;; URL: https://github.com/conao3/mlso-theme
;; Version: 1.2
;; Keywords: faces
;; Package-Requires: ((emacs "24"))
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:
;;;            _                 _   _                               _
;;;  _ __ ___ | |___  ___       | |_| |__   ___ _ __ ___   ___   ___| |
;;; | '_ ` _ \| / __|/ _ \ _____| __| '_ \ / _ \ '_ ` _ \ / _ \ / _ \ |
;;; | | | | | | \__ \ (_) |_____| |_| | | |  __/ | | | | |  __/|  __/ |
;;; |_| |_| |_|_|___/\___/       \__|_| |_|\___|_| |_| |_|\___(_)___|_|
;;;
;;; A dark, medium contrast theme with warm colors.
;;;
;;; See LICENSE for the GNU General Public License terms.

;;; Code:

(deftheme mlso
  "A dark, medium contrast theme.")

(defun mlso-theme--set-color-faces (faces)
  "Register FACES for graphical frames and terminals with at least 256 colors.
Each entry is a face name followed by a property list of face attributes."
  ;; Register unconditionally: an Emacs daemon can create both kinds of frame.
  ;; Low-color terminals keep their existing face defaults.
  (apply #'custom-theme-set-faces 'mlso
         (mapcar (lambda (face)
                   (let ((attrs (cdr face)))
                     (list (car face)
                           `((((type graphic)) ,attrs)
                             (((min-colors 256)) ,attrs)))))
                 faces)))

(let ((black       "#0E0D0B")
      (light-black "#685C50")
      (white       "#E1D771")
      (gray        "#292723")
      (red         "#FE7246")
      (green       "#43A047")
      (yellow      "#FE9D4D")
      (blue        "#83A598")
      (magenta     "#D73570")
      (cyan        "#83A5B3")
      (orange      "#FE8019")
      (salmon      "#D7875F"))

  (mlso-theme--set-color-faces
   `((default     :background ,black :foreground ,white)
     (cursor      :background ,orange :foreground ,black)
     (fringe      :inherit default :background ,black :foreground ,gray)
     (error       :foreground ,red)
     (success     :foreground ,green)
     (warning     :foreground ,yellow)
     (header-line :background ,gray)

     ;; font lock
     (font-lock-builtin-face           :foreground ,blue)
     (font-lock-comment-face           :foreground ,light-black)
     (font-lock-constant-face          :foreground ,salmon)
     (font-lock-doc-face               :foreground ,green)
     (font-lock-function-name-face     :foreground ,yellow)
     (font-lock-keyword-face           :foreground ,red)
     (font-lock-string-face            :foreground ,green)
     (font-lock-type-face              :foreground ,salmon)
     (font-lock-variable-name-face     :foreground ,cyan)
     (font-lock-reference-face         :foreground ,white)
     (font-lock-preprocessor-face      :foreground ,yellow)
     (font-lock-warning-face           :foreground ,red)
     (font-lock-negation-char-face     :foreground ,blue)
     (font-lock-comment-delimiter-face :inherit font-lock-comment-face)

     ;; search and highlight
     (highlight           :inverse-video t
                          ,@(when (>= emacs-major-version 27) '(:extend t)))
     (hl-line             :inherit highlight)
     (secondary-selection :inherit highlight)
     (isearch             :inherit highlight)
     (lazy-highlight      :inherit highlight)
     (match               :inherit highlight)
     (region              :inherit highlight)
     (minibuffer-prompt   :foreground ,orange)
     (vertical-border     :foreground ,gray)
     (isearch-fail        :inherit error                  :strike-through t)
     (link                :inherit font-lock-comment-face :underline t)

     ;; company
     (company-echo-common              :inherit match)
     (company-preview                  :inherit match)
     (company-preview-common           :inherit match)
     (company-preview-search           :inherit match)
     (company-scrollbar-bg             :background ,gray)
     (company-scrollbar-fg             :background ,white)
     (company-template-field           :inherit region)
     (company-tooltip                  :background ,gray :foreground ,white)
     (company-tooltip-annotation       :underline t)
     (company-tooltip-common           :background ,gray :underline t)
     (company-tooltip-common-selection :underline t)
     (company-tooltip-mouse            :inherit highlight)
     (company-tooltip-search           :inherit match)
     (company-tooltip-selection        :foreground ,orange)

     ;; dired
     (dired-directory  :foreground ,blue)
     (dired-flagged    :inherit error)
     (dired-header     :foreground ,orange)
     (dired-mark       :inherit success)
     (dired-marked     :foreground ,magenta)
     (dired-perm-write :foreground ,orange)
     (dired-symlink    :foreground ,yellow)
     (dired-warning    :inherit warning)
     (dired-ignored    :inherit font-lock-comment-face)

     ;; eshell
     (eshell-ls-archive    :inherit font-lock-comment-face)
     (eshell-ls-backup     :inherit font-lock-comment-face)
     (eshell-ls-clutter    :inherit font-lock-comment-face)
     (eshell-ls-product    :inherit font-lock-comment-face)
     (eshell-ls-directory  :foreground ,blue)
     (eshell-ls-executable :foreground ,magenta)
     (eshell-ls-special    :foreground ,magenta)
     (eshell-ls-symlink    :foreground ,yellow)
     (eshell-prompt        :foreground ,orange)
     (eshell-ls-missing    :inherit error)

     ;; flycheck
     (flycheck-error                   :inherit error   :underline t)
     (flycheck-info                    :inherit success :underline t)
     (flycheck-warning                 :inherit warning :underline t)
     (flycheck-error-list-checker-name :foreground ,magenta)
     (flycheck-fringe-error            :inherit error)
     (flycheck-fringe-info             :inherit success)
     (flycheck-fringe-warning          :inherit warning)

     ;; flymake
     (flymake-error           :inherit error :underline t)
     (flymake-warning         :inherit warning :underline t)
     (flymake-note            :inherit success :underline t)
     (flymake-error-fringe    :inherit error)
     (flymake-warning-fringe  :inherit warning)
     (flymake-note-fringe     :inherit success)
     (flymake-error-echo      :inherit error)
     (flymake-warning-echo    :inherit warning)
     (flymake-note-echo       :inherit success)
     (flymake-error-echo-at-eol
      :inherit (flymake-end-of-line-diagnostics-face error))
     (flymake-warning-echo-at-eol
      :inherit (flymake-end-of-line-diagnostics-face warning))
     (flymake-note-echo-at-eol
      :inherit (flymake-end-of-line-diagnostics-face success))

     ;; magit
     (magit-blame-time                  :foreground ,green)
     (magit-blame-name                  :foreground ,orange)
     (magit-blame-heading               :foreground ,yellow)
     (magit-blame-hash                  :foreground ,yellow)
     (magit-blame-summary               :foreground ,yellow)
     (magit-blame-date                  :foreground ,green)
     (magit-reflog-amend                :foreground ,white)
     (magit-reflog-other                :foreground ,white)
     (magit-reflog-rebase               :foreground ,white)
     (magit-reflog-remote               :foreground ,white)
     (magit-reflog-reset                :foreground ,white)
     (magit-reflog-commit               :foreground ,white)
     (magit-reflog-merge                :foreground ,orange)
     (magit-branch                      :foreground ,white)
     (magit-branch-current              :foreground ,magenta)
     (magit-branch-local                :foreground ,blue)
     (magit-branch-remote               :foreground ,cyan)
     (magit-diff-file-header            :foreground ,yellow)
     (magit-diff-file-heading           :foreground ,blue)
     (magit-diff-file-heading-highlight :foreground ,blue)
     (magit-diff-file-heading-selection :foreground ,blue :background ,white)
     (magit-diff-hunk-heading           :foreground ,yellow)
     (magit-diff-hunk-heading-highlight :foreground ,yellow)
     (magit-diff-hunk-heading-selection :foreground ,white)
     (magit-diff-added                  :foreground ,green)
     (magit-diff-removed                :foreground ,salmon)
     (magit-diff-context                :foreground ,white)
     (magit-diff-added-highlight        :foreground ,green :weight bold)
     (magit-diff-removed-highlight      :foreground ,salmon)
     (magit-diff-context-highlight      :foreground ,light-black)
     (magit-diff-base                   :foreground ,light-black)
     (magit-diff-base-highlight         :foreground ,light-black)
     (magit-diff-lines-boundary         :foreground ,white)
     (magit-diff-lines-heading          :foreground ,white)
     (magit-hash                        :foreground ,yellow)
     (magit-item-highlight              :background ,light-black)
     (magit-log-author                  :foreground ,orange)
     (magit-log-date                    :foreground ,white)
     (magit-log-graph                   :foreground ,gray)
     (magit-process-ng                  :foreground ,orange)
     (magit-process-ok                  :foreground ,yellow)
     (magit-section-heading             :foreground ,orange)
     (magit-section-highlight           :weight bold)
     (magit-section-heading-selection   :foreground ,orange)
     (magit-section-title               :foreground ,orange)
     (magit-cherry-equivalent           :foreground ,orange)
     (magit-cherry-unmatched            :foreground ,gray)
     (magit-reflog-checkout             :foreground ,blue)
     (magit-reflog-cherry-pick          :foreground ,green)
     (magit-bisect-bad                  :inherit error)
     (magit-bisect-good                 :inherit success)
     (magit-bisect-skip                 :foreground ,white)
     (magit-diff-conflict-heading       :foreground ,white)
     (magit-dimmed                      :foreground ,white)

     ;; modeline
     (mode-line           :foreground ,white :background ,gray)
     (mode-line-inactive  :foreground ,white :background ,gray)
     (mode-line-buffer-id :foreground ,orange :background ,gray)

     ;; term
     (term               :foreground ,white :background ,black)
     (term-color-black   :foreground ,white)
     (term-color-blue    :foreground ,blue)
     (term-color-cyan    :foreground ,cyan)
     (term-color-green   :foreground ,green)
     (term-color-magenta :foreground ,magenta)
     (term-color-red     :foreground ,red)
     (term-color-white   :foreground ,black)
     (term-color-yellow  :foreground ,yellow)

     ;; line numbers
     (line-number              :inherit default :foreground ,light-black)
     (line-number-current-line :inherit default :foreground ,orange :background ,gray)

     ;; ido
     (ido-first-match :foreground ,orange)
     (ido-only-match  :foreground ,orange)
     (ido-subdir      :foreground ,blue)
     (ido-indicator   :foreground ,black :background ,green)

     ;; show-paren
     (show-paren-match    :inherit cursor)
     (show-paren-mismatch :inherit error)

     ;; slime
     (slime-repl-inputed-output-face :foreground ,white)

     ;; which key
     (which-key-key-face                   :foreground ,blue)
     (which-key-separator-face             :foreground ,orange)
     (which-key-note-face                  :foreground ,white)
     (which-key-command-description-face   :foreground ,white)
     (which-key-local-map-description-face :foreground ,white)
     (which-key-highlighted-command-face   :foreground ,yellow)
     (which-key-group-description-face     :foreground ,red)
     (which-key-special-key-face           :foreground ,magenta)
     (which-key-docstring-face             :foreground ,green))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'mlso)

(provide 'mlso-theme)

;;; mlso-theme.el ends here
