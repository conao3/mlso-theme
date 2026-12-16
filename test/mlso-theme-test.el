;;; mlso-theme-test.el --- MLSO theme regression tests -*- lexical-binding: t; -*-

;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:

;; Test the public theme loader and display-specific face specifications.

;;; Code:

(require 'cl-lib)
(require 'ert)

(defconst mlso-theme-test--root
  (file-name-as-directory
   (expand-file-name ".." (file-name-directory load-file-name)))
  "Root directory of the MLSO checkout or test fixture.")

(defmacro mlso-theme-test--with-theme (&rest body)
  "Load MLSO without enabling it, then evaluate BODY."
  (declare (indent 0) (debug t))
  `(let ((custom-theme-load-path
          (cons mlso-theme-test--root custom-theme-load-path)))
     (load-theme 'mlso t t)
     ,@body))

(defun mlso-theme-test--face-spec (face)
  "Return the face specification MLSO registered for FACE."
  (nth 3 (cl-find face (get 'mlso 'theme-settings) :key #'cadr)))

(defun mlso-theme-test--attributes (face display colors)
  "Choose MLSO's FACE attributes for DISPLAY with COLORS color cells."
  (cl-letf (((symbol-function 'window-system) (lambda (&optional _) display))
            ((symbol-function 'display-color-cells) (lambda (&optional _) colors)))
    (face-spec-choose (mlso-theme-test--face-spec face))))

(ert-deftest mlso-theme-discoverable-without-activating ()
  (let ((enabled (copy-sequence custom-enabled-themes)))
    (mlso-theme-test--with-theme
      (should (memq 'mlso (custom-available-themes)))
      (should (custom-theme-p 'mlso))
      (should (featurep 'mlso-theme))
      (should (equal enabled custom-enabled-themes))
      (should (mlso-theme-test--face-spec 'default)))))

(ert-deftest mlso-theme-selects-the-palette-per-display ()
  (mlso-theme-test--with-theme
    (let ((expected '(:background "#0E0D0B" :foreground "#E1D771")))
      (should (equal (mlso-theme-test--attributes 'default 'x 16) expected))
      (should (equal (mlso-theme-test--attributes 'default nil 256) expected))
      (should (equal (mlso-theme-test--attributes 'default 'haiku 256) expected))
      (should (equal (mlso-theme-test--attributes 'default nil 16777216)
                     expected))
      (should-not (mlso-theme-test--attributes 'default nil 255))
      (should-not (mlso-theme-test--attributes 'font-lock-keyword-face nil 8)))))

(ert-deftest mlso-theme-registers-valid-unique-face-settings ()
  (mlso-theme-test--with-theme
    (let ((seen (make-hash-table :test 'eq)))
      (dolist (setting (get 'mlso 'theme-settings))
        (should (eq (car setting) 'theme-face))
        (let ((face (nth 1 setting)))
          (should-not (gethash face seen))
          (puthash face t seen)
          (dolist (variant (nth 3 setting))
            (let ((attrs (cadr variant)))
              (while attrs
                (should (cdr attrs))
                (should (assq (pop attrs) face-attribute-name-alist))
                (pop attrs))))))
      (should (gethash 'default seen))
      (should (gethash 'eshell-ls-archive seen))
      (should (gethash 'magit-reflog-cherry-pick seen)))))

(ert-deftest mlso-theme-retains-and-corrects-syntax-and-magit-faces ()
  (mlso-theme-test--with-theme
    (should (equal (mlso-theme-test--attributes 'font-lock-negation-char-face 'x 256)
                   '(:foreground "#83A598")))
    (should (equal (mlso-theme-test--attributes 'magit-reflog-cherry-pick 'x 256)
                   '(:foreground "#43A047")))
    (should (equal (mlso-theme-test--attributes 'magit-diff-added-highlight 'x 256)
                   '(:foreground "#43A047" :weight bold)))))

(ert-deftest mlso-theme-flymake-faces-use-the-severity-palette ()
  (mlso-theme-test--with-theme
    (dolist (severity '((error error "#FE7246")
                        (warning warning "#FE9D4D")
                        (note success "#43A047")))
      (let ((prefix (format "flymake-%s" (car severity)))
            (base (nth 1 severity))
            (color (nth 2 severity)))
        (should (equal (mlso-theme-test--attributes base nil 256)
                       (list :foreground color)))
        (should (equal (mlso-theme-test--attributes (intern prefix) nil 256)
                       (list :inherit base :underline t)))
        (dolist (suffix '("-fringe" "-echo"))
          (should (equal (mlso-theme-test--attributes
                          (intern (concat prefix suffix)) 'x 256)
                         (list :inherit base))))
        (should (equal (mlso-theme-test--attributes
                        (intern (concat prefix "-echo-at-eol")) 'x 256)
                       (list :inherit (list 'flymake-end-of-line-diagnostics-face
                                            base))))))))

(ert-deftest mlso-theme-load-theme-and-disable-on-the-current-frame ()
  (let ((custom-theme-load-path (cons mlso-theme-test--root custom-theme-load-path))
        (before (face-background 'default)))
    (unwind-protect
        (progn
          (load-theme 'mlso t)
          (should (custom-theme-enabled-p 'mlso))
          (if (or (display-graphic-p) (>= (display-color-cells) 256))
              (progn
                (should (equal (face-background 'default) "#0E0D0B"))
                (should (equal (face-foreground 'font-lock-negation-char-face)
                               "#83A598"))
                (require 'flymake)
                (should (eq (face-attribute 'flymake-note :inherit) 'success))
                (should (face-attribute 'flymake-note :underline)))
            (should (equal (face-background 'default) before))))
      (disable-theme 'mlso))
    (should-not (custom-theme-enabled-p 'mlso))
    (should (equal (face-background 'default) before))))

;;; mlso-theme-test.el ends here
