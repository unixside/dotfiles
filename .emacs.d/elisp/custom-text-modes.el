;; -*- lexical-binding: t; -*-
(require 'custom-functions)

(bind-key "C-o" #'lean/open-file-current-window)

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
        org-hide-emphasis-markers t
        org-yank-image-save-method "./img/")

  (defun org-mode-insert-src-block ()
    "Insert a template src"
    (interactive)
    (org-insert-structure-template "src"))

  (bind-key "C-c i s" #'org-mode-insert-src-block)
  (bind-key "C-c i p" #'yank-media)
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
  (org-mode . (lambda () (org-superstar-mode 1))))

;; My own sustem for write notes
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
