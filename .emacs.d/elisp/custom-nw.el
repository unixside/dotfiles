;; -*- lexical-binding: t; -*-

;; Line Numbers
(use-package display-line-numbers
  :ensure nil
  :config
  (setq display-line-numbers-width 3)
  :hook
  (prog-mode . display-line-numbers-mode))

;; Theme
(require-theme 'modus-themes)
;; (setq modus-vivendi-palette-overrides modus-themes-preset-overrides-faint
;;       modus-operandi-palette-overrides modus-themes-preset-overrides-intense)


(use-package lean-themes
  :load-path (lambda ()  (expand-file-name "~/Repos/lean-themes/")))

(use-package gnome-dark-style
  :straight t
  :custom
  (gnome-light-theme 'rose-pine-dawn)
  (gnome-dark-theme 'tokyonight-night)
  :config
  (setopt gnome-dark-style-sync t))

;; Rewrite faces on the fly
(use-package owr-faces
  :load-path (lambda () (expand-file-name "~/Repos/owr-faces/"))
  :config
  (setq owr-faces-face-attrs-preferences
        `((default :weight regular)
		  (bold :weight bold)
		  (line-number :slant italic)
		  (line-number-current-line :slant italic)
		  (font-lock-keyword-face  :weight bold :slant italic)
		  (font-lock-constant-face :slant italic)
		  (font-lock-function-name-face :weight bold :slant italic)
		  (font-lock-function-call-face :weight bold :slant italic)
		  (font-lock-variable-name-face :weight bold)
		  (font-lock-doc-face  :slant italic)
		  (font-lock-comment-face  :slant italic)
		  (font-lock-type-face :weight bold)
		  (font-lock-builtin-face :weight bold)
          (header-line :inherit nil)
          (mode-line :box nil :underline nil)
          (mode-line-active :box nil :underline nil)
          (mode-line-inactive :box nil :underline nil)
          
          ,@(mapcar
             (lambda (face)
               (let ((name (intern (format "rainbow-delimiters-%s-face"
                                           (symbol-name face)))))
                 `(,name :weight bold)))
             '(depth-1 depth-2 depth-3 depth-4 depth-5 depth-6 depth-7
                       depth-8 depth-9 unmatched mismatched))
          ))
  (add-hook 'owr-faces-functions-hook 'lean-background-transparency)
  (owr-faces-mode t))

(provide 'custom-nw)
;;; custom-nw.el ends here
