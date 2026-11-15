;; -*- lexical-binding: t; -*-


;; Preferences

;; Scrolling
(pixel-scroll-precision-mode 1)
(setq-default scroll-conservatively 101
              scroll-margin 0
              scroll-step 2)

;; Enable pop-up-windows
(setq pop-up-windows t)

;; Short comfirmation
(fset 'yes-or-no-p 'y-or-n-p)

;; Auto close brackets
(electric-pair-mode t)

;; Replace or delete selection text when paste
(delete-selection-mode 1)

;; Default display width of tabs
(setq-default tab-width 4)

;; Prefer spaces for indentation by default
(setq-default indent-tabs-mode nil)

;; Disable backup files
(setq make-backup-files nil)

;; Help
(setq help-window-select t)

;; Disable Menu bar
(menu-bar-mode -1)

;; Disable Scroll bar
(scroll-bar-mode -1)

;; Disable Tools bar
(tool-bar-mode -1)

;; Disable hightlight to cursor current line
(global-hl-line-mode -1)

;; Disable Tab Bar
(tab-bar-mode -1)

(provide 'custom-preferences)
;;; custom-preferences.el ends here
