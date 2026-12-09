;; -*- lexical-binding: t; -*-

(require 'custom-functions)

;; M-<up>
(bind-key "M-[ 1 ; 3 a" #'move-line-up)

;; M-<down>
(bind-key "M-[ 1 ; 3 b" #'move-line-down)

;; C-<up>
(bind-key "M-[ 1 ; 5 a" 'backward-paragraph)

;; C-<down>
(bind-key "M-[ 1 ; 5 b" 'forward-paragraph)

;; C-<Home>
(bind-key "M-[ 1 ; 5 h" 'beginning-of-buffer)

;; C-<End>
(bind-key "M-[ 1 ; 5 f" 'end-of-buffer)

(provide 'custom-nw-bindings)
;; custom-nw-bindings.el ends here
