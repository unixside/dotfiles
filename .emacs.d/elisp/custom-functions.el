;;; custom-functions.el --- own functions -*- lexical-binding: t -*-

;; Enable transparent background
(defun lean-background-transparency ()
  "Enable transparency when is terminal mode or CONFIRM is t."
  (unless (display-graphic-p)
    (set-face-background 'default "unsepecific-bg")
    (set-face-background 'line-number "unsepecific-bg")
    (set-face-background 'fringe "unsepecific-bg")))

;; Search keybindings
(use-package which-key
  :ensure nil
  :config
  (which-key-mode t))

;; Functions
(defun move-line (n)
  "Move the current line up or down by N lines."
  (interactive "p")
  (setq col (current-column))
  (beginning-of-line)
  (setq start (point))
  (end-of-line) (forward-char)
  (setq end (point))
  (let ((line-text (delete-and-extract-region start end)))
    (forward-line n)
    (insert line-text)
    ;; restore point to original column in moved line
    (forward-line -1)
    (forward-char col)))

(defun move-line-up (n)
  "Move the current line up by N lines."
  (interactive "p")
  (move-line (if (null n) -1 (- n))))

(defun move-line-down (n)
  "Move the current line down by N lines."
  (interactive "p")
  (move-line (if (null n) 1 n)))

(bind-key "M-<up>" #'move-line-up)
(bind-key "M-[ 1 ; 3 a" #'move-line-up)
(bind-key "M-<down>" #'move-line-down)
(bind-key "M-[ 1 ; 3 b" #'move-line-down)

(defun lean/copy-line ()
  "Copies the current line without moving the column cursor."
  (interactive)
  (let* ((line (buffer-substring-no-properties
		(line-beginning-position)
		(line-end-position)))
	 (new-pos (+ (length line) (point) 1)))
    (end-of-line)
    (insert (format "\n%s" line))
    (goto-char new-pos)))

(bind-key "C-c ." #'lean/copy-line)

(defun lean/open-file-current-window ()
  "Open org file link in current window."
  (interactive)
  (let ((org-link-frame-setup (cons (cons 'file 'find-file)
                              org-link-frame-setup)))
    (org-open-at-point)))

(provide 'custom-functions)
;;; custom-functions.el ends here
