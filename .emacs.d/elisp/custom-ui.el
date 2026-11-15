;;; custom-ui.el --- config for gui -*- lexical-binding: t -*-

;; Interface
(use-package frame
  :ensure nil
  :config
  (setq default-frame-alist '((min-height . 1)
				              (min-width  . 1)
				              (width      . 100)
				              (height     . 30)
				              (left-fringe . 0)
				              (right-fringe . 0)
				              (internal-border-width . 24)
				              (vertical-scroll-bars . nil)
                              (undecorated . t)
                              (alpha-background . 1.0))
	    initial-frame-alist default-frame-alist
        frame-resize-pixelwise t
        frame-inhibit-implied-resize t)
  (setq-default window-divider-default-right-width 24
    	        window-divider-default-places 'right-only
    	        left-margin-width 0
    	        right-margin-width 0
    	        window-combination-resize nil)
  (window-divider-mode t))

;;; Icons
(use-package nerd-icons
  :straight t)

;;; Header line and mode-line
(use-package lean-modeline
  :load-path (lambda () (expand-file-name "~/Repos/lean-modeline/"))
  :config
  (setq lean-modeline-prefix-function 'lean/nano-ui-prefix
        lean-modeline-prefix-padding 2.0
        lean-modeline-text-scale-factor 1.0
        lean-modeline-icon-scale-factor 1.5)
  (lean-modeline-mode t)
  (lean/thin-mode-line)
  (add-hook 'owr-faces-functions-hook 'lean/thin-mode-line))

;; Themes
(require-theme 'modus-themes)

(use-package lean-themes
  :load-path (lambda () (expand-file-name "~/Repos/lean-themes/")))

(use-package gnome-dark-style
  :straight t
  :custom
  (gnome-light-theme 'rose-pine-dawn)
  (gnome-dark-theme 'tokyonight-night)
  :config
  (setopt gnome-dark-style-sync t))

;;; Font

(set-frame-font "Iosevka NF")

;;; Override faces on the fly
(use-package owr-faces
  :load-path (lambda () (expand-file-name "~/Repos/owr-faces/"))
  :config
  (setq owr-faces-face-attrs-preferences
        `(;;(default :family "Iosevka NF" :weight light)
          (default :height 140 :weight light) 
		  (bold :weight bold)
		  (line-number :slant italic)
		  (line-number-current-line :slant italic)
		  (font-lock-keyword-face  :weight regular :slant italic)
		  (font-lock-constant-face :slant italic)
		  (font-lock-function-name-face :weight regular :slant italic)
		  (font-lock-function-call-face :weight regular :slant italic)
		  (font-lock-variable-name-face :weight regular)
		  (font-lock-doc-face  :slant italic)
		  (font-lock-comment-face :weight regular :slant italic)
		  (font-lock-type-face :weight regular)
		  (font-lock-builtin-face :weight regular)
          (header-line :inherit nil)

          (mode-line :box nil :underline nil)
          (mode-line-active :box nil :underline nil)
          (mode-line-inactive :box nil :underline nil)
          
          (org-document-title :family "Roboto Slab"
                              :weight bold :height 2.2)
          (org-document-info :family "Roboto Mono" :slant italic)
          (org-document-info-keyword :family "Roboto Mono")
          (org-meta-line :family "Roboto Mono")
          (org-verbatim :family "Roboto Mono" :weight regular :height 1.0)
          (org-block :family "Roboto Mono" :weight regular)
          (org-block-begin-line :family "Roboto Mono")
          (org-block-end-line :family "Roboto Mono")
          (org-level-1 :family "Roboto Slab" :weight bold :height 1.8)
          (org-level-2 :family "Roboto Slab" :weight bold :height 1.6)
          (org-level-3 :family "Roboto Slab" :weight bold :height 1.55)
          (org-level-4 :family "Roboto Slab" :weight bold :height 1.4)
          (org-level-5 :family "Roboto Slab" :weight bold :height 1.1)
          (org-level-6 :family "Roboto Slab" :weight bold :height 1.0)
          (org-level-7 :family "Roboto Slab" :weight bold :height 1.0)
          (org-level-8 :family "Roboto Slab" :weight bold :height 1.0)
          (variable-pitch :family "Roboto"
                          :height 1.0 :weight light)
          (italic :family "Roboto" :height 1.0)
          (fixed-pitch :family "Roboto Mono")
          ,@(mapcar
             (lambda (face)
               (let ((name (intern (format "rainbow-delimiters-%s-face"
                                           (symbol-name face)))))
                 `(,name :weight regular)))
             '(depth-1 depth-2 depth-3 depth-4 depth-5 depth-6 depth-7
                       depth-8 depth-9 unmatched mismatched))
          ))
  
  (add-hook 'owr-faces-functions-hook 'lean-background-transparency)
  (owr-faces-mode t))

(provide 'custom-ui)
;;; custom-ui.el ends here
