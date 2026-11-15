;; -*- lexical-binding: t; -*-

;; History
(use-package savehist
  :ensure nil
  :config
  (savehist-mode t))

;; Recent files
(use-package recentf
  :ensure nil
  :config
  (setq recentf-max-menu-items 10
	recentf-max-saved-items 100)
  (recentf-mode)
  (bind-key "C-x C-r" #'recentf))

(provide 'custom-history)
;;; custom-history.el ends here
