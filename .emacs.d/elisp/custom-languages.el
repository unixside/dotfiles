;; -*- lexical-binding: t; -*-

;; Languages
(use-package kdl-mode
  :straight t)

(use-package markdown-mode
  :straight t)

(use-package rust-mode
  :straight t
  :bind
  ("C-c C-c" . rust-compile)
  ("C-c C-r" . rust-run))

(use-package systemd
  :straight t
  :config
  (with-eval-after-load 'eglot
    (add-to-list 'eglot-server-programs
                 '(systemd-mode "/usr/bin/systemd-lsp"))))

;; Syntax Highlighting with Tree Sitter
(defvar treesit-modes-list
  '(("\\.py\\'"  . python-ts-mode)
    ("\\.js\\'"  . js-ts-mode)
    ("\\.ts\\'"  . typescript-ts-mode)
    ("\\.jsx\\'" . tsx-ts-mode)
    ("\\.tsx\\'" . tsx-ts-mode)
    ("\\.rs\\'"  . rust-ts-mode)
    ("\\.cpp\\'" . c++-ts-mode)
    ("\\.c\\'"   . c-ts-mode)
    ("\\.lua\\'" . lua-ts-mode))
  "List of extensions and Tree Sitter Modes for add to `auto-mode-alist'.")

(dolist (mode treesit-modes-list)
  (add-to-list 'auto-mode-alist mode))

;; Add Tree Sitter Modes with hooks
(add-hook 'sh-mode-hook #'bash-ts-mode)

;; Options for specific modes
(setq typescript-ts-mode-indent-offset 4)

(provide 'custom-languages)
;;; custom-languages.el ends here
