;; -*- lexical-binding: t; -*-

;; Encoding

;; Default to utf-8 encoding
(set-default-coding-systems 'utf-8)

;; Add utf-8 at the front for automatic detection.
(prefer-coding-system       'utf-8)

;; Set coding system of terminal output
(set-terminal-coding-system 'utf-8)

; Set coding system for keyboard input on TERMINAL
(set-keyboard-coding-system 'utf-8)

;; Set up multilingual environment
;; (set-language-environment "English")

;; Dictionary
(use-package ispell
  :ensure nil
  :config
  (setq ispell-program-name "hunspell")

  ;; Force Hunspell to find defualt path of Linux
  (setq ispell-hunspell-dict-paths-alist
        '(("es_AR" "/usr/share/hunspell/es_AR.aff")))

  ;; Set default dictionary with specific name
  (setq ispell-dictionary "es_AR"
        ispell-alternate-dictionary "/usr/share/hunspell/es_AR.dic"))

(provide 'custom-encoding)
;;; custom-encoding.el ends here
