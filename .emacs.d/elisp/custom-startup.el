;; -*- lexical-binding: t; -*-

;;; Startup

;; Disable start-up screen
(setq-default  inhibit-startup-screen t)

;; Disable startup message
(setq-default inhibit-startup-message t)

;; Disable initial echo message
(setq-default inhibit-startup-echo-area-message t)

;; Set text mode as inital mode
(setq-default initial-major-mode 'text-mode)

;; Open *scratch* buffer at init
(setq-default initial-buffer-choice t)

;; Message for the initial *scratch* buffer
(setq-default initial-scratch-message "")

;; Custom frame title format
(unless (alist-get 'undecorated initial-frame-alist)
  (setq-default frame-title-format "GNU/Emacs - %b"))

(provide 'custom-startup)
;;; custom-startup.el ends here
