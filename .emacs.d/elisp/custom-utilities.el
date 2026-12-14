;; -*- lexical-binding: t; -*-

;;; Utilities

(use-package magit
  :straight t)

(use-package rainbow-mode
  :straight t)

(use-package rainbow-delimiters
  :straight t
  :hook
  (prog-mode . rainbow-delimiters-mode))

;; Ibuffer
(bind-key "C-x C-b" #'ibuffer)

;; Multiple cursors
(use-package multiple-cursors
  :straight t
  :bind
  ("C->" . mc/mark-next-like-this)
  ("C-< ," . mc/mark-previous-like-this)
  ("C-c C-<" . mc/mark-all-like-this))

;; Documentation
(use-package eldoc
  :ensure nil
  :config
  (global-eldoc-mode t))

(use-package  posframe
  :straight t)

(provide 'custom-utilities)
;;; custom-utilities.el ends here
