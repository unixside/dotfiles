;;; init.el --- My personal config for GNU/Emacs  -*- lexical-binding: t -*-
;;; Commentary:

;;; Code:

;;; Package manager
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(straight-use-package 'use-package)

;; Custom files
(add-to-list 'load-path (expand-file-name "~/.dotfiles.git/.emacs.d/elisp"))

(require 'custom-startup)
(require 'custom-encoding)
(require 'custom-preferences)
(require 'custom-history)
(require 'custom-languages)
(require 'custom-programming)
(require 'custom-builtin-completions)
(require 'custom-utilities)
(require 'custom-functions)
(require 'custom-text-modes)

(if (display-graphic-p)
    (require 'custom-ui)
  (require 'custom-nw)
  (require 'custom-nw-bindings))

(provide 'init)
;;; init.el ends here
