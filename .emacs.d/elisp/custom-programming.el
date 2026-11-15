;; -*- lexical-binding: t; -*-

;;; Programming

;; Project
(require 'project)

;; Eglot, Client for Language Servers Programming
(use-package eglot
  :ensure nil
  :hook
  ((rust-ts-mode
    python-ts-mode
    js-ts-mode
    typescript-ts-mode
    tsx-ts-mode
    lua-ts-mode
    c-ts-mode
    qml-ts-mode
    systemd-mode) . eglot-ensure)
  :config
  (add-to-list
   'eglot-server-programs
   '((rust-ts-mode rust-mode) .
     ("rustup" "run" "stable" "rust-analyzer"
      :initializationOptions (:check
                              (:command "clippy")))))
  (add-to-list 'project-vc-extra-root-markers "tsconfig.json")
  (add-to-list 'eglot-ignored-server-capabilities :semanticTokensProvider))

;; Check erros on the fly
(use-package flymake
  :ensure nil
  :config
  (setq flymake-indicator-type 'margins
        flymake-margin-indicator-position 'right-margin))

(provide 'custom-programming)
;;; custom-programming.el ends here
