;; -*- lexical-binding: t; -*-

;; (require 'custom-builtin-completions)

;;; Completions
;; (use-package corfu
;;   :straight t
;;   :init
;;   (global-corfu-mode t)
;;   (corfu-popupinfo-mode t)
;;   :config
;;   (setq corfu-auto t
;; 	    corfu-auto-prefix 2
;; 	    corfu-auto-delay 0.2
;; 	    corfu-separator ?\s
;; 	    corfu-quit-at-boundary nil
;; 	    corfu-quit-no-match t
;; 	    corfu-preview-current nil
;; 	    corfu-on-exact-match nil
;; 	    corfu-scroll-margin 5
;; 	    corfu-popupinfo-delay 1.0))

(use-package cape
  :straight t
  :init
  (setq cape-dict-file "/usr/share/dict/spanish")
  (add-hook 'completion-at-point #'cape-dabbrev)
  (add-hook 'completion-at-point #'cape-file)  
  (add-hook 'completion-at-point #'cape-elisp-block)
  (add-hook 'completion-at-point #'cape-dabbrev)
  (add-hook 'text-mode-hook #'(lambda () (add-to-list 'completion-at-point #'cape-dict))))

(use-package orderless
  :straight t
  :config 
  (setq completion-styles '(substring basic orderless)
	orderless-component-separator 'orderless-escapable-split-on-space
	read-file-name-completion-ignore-case t
	read-buffer-completion-ignore-case t
	completion-ignore-case t))

;; Mini Buffer
(use-package vertico
  :straight t
  :config
  (setq vertico-resize nil
	vertico-count 10
	vertico-count-format nil)
  (vertico-mode))

;; (use-package vertico-posframe
;;   :straight t
;;   :init
;;   (vertico-posframe-mode 1))

;; (use-package vertico-posframe-preview
;;   :straight (:type git :host github :repo "kn66/vertico-posframe-preview")
;;   :init
;;   (vertico-posframe-preview-mode 1))

(use-package consult
  :straight t
  :config
  (setq consult-preview-key nil)
  (defun my/consult-line ()
    "Consult line with live preview"
    (interactive)
    (let ((consult-preview-key 'any)
          (mini-frame-resize 'grow-only)) ;; !! Important
      (consult-line)))

  (defun my/consult-goto-line ()
    "Consult goto line with live preview"
    (interactive)
    (let ((consult-preview-key 'any))
      (consult-goto-line)))

  (bind-key "C-x C-r" #'consult-recent-file)
  (bind-key "C-x h"   #'consult-outline)
  (bind-key "C-x b"   #'consult-buffer)
  (bind-key "C-c h"   #'consult-history)
  (bind-key "C-s"     #'my/consult-line)
  (bind-key "M-g g"   #'my/consult-goto-line)
  (bind-key "M-g M-g" #'my/consult-goto-line))

(use-package marginalia
  :straight t
  :config
  (setq-default marginalia--ellipsis "…"    ; Nicer ellipsis
		marginalia-align 'right     ; right alignment
		marginalia-align-offset -1) ; one space on the right
  (marginalia-mode))

(provide 'custom-completions)
;;; custom-completions.el ends here
