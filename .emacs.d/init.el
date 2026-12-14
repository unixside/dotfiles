;;; init.el --- My personal config for GNU/Emacs  -*- lexical-binding: t -*-
;;; Commentary:

;;; Code:

;; Custom files
(add-to-list 'load-path (expand-file-name "~/.dotfiles.git/.emacs.d/elisp"))

(if (display-graphic-p)
      (require 'custom-graphic-init)
  (require 'custom-nw-init))

(provide 'init)
;;; init.el ends here
