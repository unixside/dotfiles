;; -*- lexical-binding: t; -*-
(require 'custom-functions)

(bind-key "C-o" #'lean/open-file-current-window)

;; Deshabilitar lock files — evita operaciones extra sobre FUSE
(setq create-lockfiles nil)

;; Auto-saves en directorio local, no en el mount FUSE
;; (setq auto-save-file-name-transforms
;;       `((".*" ,(expand-file-name "emacs-autosave/" temporary-file-directory) t)))

;; Flyspell lazy: chequeo ortográfico diferido con idle timers
(use-package flyspell-lazy
  :straight t
  :hook (flyspell-mode . flyspell-lazy-mode))

(use-package org-superstar
  :straight t
  :config
  (setq org-superstar-headline-bullets-list '("☉" "◯" "⬤" "◯" "⬤" "○" "●")))

;;; Org Mode
(use-package org
  :ensure nil
  :custom
  (org-image-actual-width 500)
  :config
  (setq org-hide-leading-stars nil
        org-hide-emphasis-markers nil
        org-yank-image-save-method "./img/"
        org-element-use-cache t
        org-image-align 'center)

  (defun org-mode-insert-src-block ()
    "Insert a template src"
    (interactive)
    (org-insert-structure-template "src"))

  (bind-key "C-c i s" #'org-mode-insert-src-block 'org-mode-map)
  (bind-key "C-c i p" #'yank-media 'org-mode-map)
  (advice-add 'yank-media :after
              (lambda (&rest _)
                (org-link-preview-region
                 (line-beginning-position)
                 (line-end-position))))
  :hook
  (org-mode . org-indent-mode)
  (org-mode . visual-line-mode)
  (org-mode . variable-pitch-mode)
  (org-mode . flyspell-mode)
  (org-mode . (lambda () (org-superstar-mode 1)))
  ;; Mantener monospace en bloques de código, tablas y verbatim
  (org-mode . (lambda ()
                (setq-local face-remapping-alist
                            '((org-code . fixed-pitch)
                              (org-verbatim . fixed-pitch)
                              ;; (org-block . fixed-pitch)
                              (org-block-begin-line . fixed-pitch)
                              (org-block-end-line . fixed-pitch)
                              (org-table . fixed-pitch))))))

;; My own system for write notes
(use-package own-notes
  :load-path (lambda () (expand-file-name "~/Repos/own-notes"))
  :config
  (setq own-notes-directory "~/Drive/Org/Notas")
  (bind-key "M-n n" 'own-notes)
  (bind-key "M-n s" 'own-notes-subdirectory)
  (bind-key "M-n l" 'own-notes-add-link))

;; Custom mode for pgn files.
(use-package pgna-mode
  :load-path (lambda () (expand-file-name "~/Repos/pgna-mode")))

(provide 'custom-text-modes)
;;; custom-text-modes.el ends here
