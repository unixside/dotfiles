;; -*- lexical-binding: t; -*-
(require 'posframe)

(defgroup posframe-tools nil "Group of utilities writen with posframe library.")
(defgroup posframe-tools-faces nil "Group for posframe utilities faces.")

(defface posframe-prompt-face
  '((t :inherit minibuffer-prompt
       :slant italic
       :weight bold))
  "Face for posframe inputs prompts."
  :group 'posframe-tools-faces)

(defvar posframe-default-directory "~/")

(defvar input-posframe-buffer       " *input-posframe*")
(defvar completions-posframe-buffer " *completion-posframe*")
(defvar preview-posframe-buffer     " *preview-posframe*")
(defvar notify-posframe-buffer      " *notify-posframe*")

(defun posframe-preview (type content)
  "TODO: Docstring.")

(defun posframe-notify (input)
  "TODO: Dcostring."
  (when (and input (stringp input))
    (posframe-show (get-buffer-create notify-posframe-buffer)
                   :string (format " %s " input)
                   :poshandler #'posframe-notify-poshandler
                   :border-width 3
                   :border-color "red"
                   :internal-border-width 10
                   :background-color "white"
                   :timeout 3)))

(defvar posframe-completions-list nil)
(defvar posframe-input-x-offset nil)
(defvar posframe-input-y-offset 100)
(defvar posframe-completions-x-offset nil)
(defvar posframe-completions-y-offset 150)

(defun posframe-input-poshandler (info)
  (let* ((x-offset
          (or posframe-input-x-offset
              (alist-get 'internal-border-width default-frame-alist) 0))
         (y-offset
          (or posframe-input-y-offset
              (ceiling (* (frame-height)  0.5)) 0)))

    (unless posframe-input-x-offset
      (setopt posframe-input-x-offset x-offset))

    (unless posframe-input-y-offset
      (setopt posframe-input-y-offset y-offset))
    
    (cons posframe-input-x-offset posframe-input-y-offset)))

(defun posframe-completions-poshandler (info)
  (let* ((x-offset
          (or posframe-completions-x-offset
              (alist-get 'internal-border-width default-frame-alist) 0))
         (y-offset
          (or posframe-completions-y-offset
              (ceiling (* x-offset 3)) 0)))

    (unless posframe-completions-x-offset
      (setopt posframe-completions-x-offset x-offset))

    (unless posframe-completions-y-offset
      (setopt posframe-completions-y-offset y-offset))
    
    (cons posframe-completions-x-offset posframe-completions-y-offset)))

(defun posframe-input (prompt func-completions func-return)
  "TODO: Docstring."
  (let ((input "") (selected "") (close nil))
    (unwind-protect
        (while (not close)
          ;; Show input buffer
          (posframe-show (get-buffer-create input-posframe-buffer)
                         :string (format "%s %s" prompt input)
                         :poshandler #'posframe-input-poshandler
                         :width (frame-width)
                         :cursor nil
                         :internal-border-width 2
                         :internal-border-color "blue"
                         :background-color "white"
                         :timeout 1000)

          ;; Update candidates list and show completions buffer
          (setopt posframe-completions-list (funcall func-completions input))
          (posframe-completions-show)

          ;; Keys handler
          (let ((key (read-key)))
            (cond
             ((eq key ?\r) (setq close t selected (concat selected input)))
             ((eq key ?\t) (setopt input (try-completion input posframe-completions-list)))
             ((eq key ?\C-w) (setopt input ""))
             ((eq key ?\C-g) (setopt input nil close t))
             ((or (eq key 127) (eq key 'backspace))
              (unless (string-empty-p input)
                (setopt input (substring input 0 -1))))
             ((characterp key)
              (setopt input (concat input (char-to-string key))))))

          (when (directory-name-p input)
            (setopt selected (concat selected input))))
      (posframe-delete input-posframe-buffer)
      (posframe-completions-delete)
      (when selected (funcall func-return selected)))))

(defun posframe-completions-show ()
  "TODO: Docstring."
  (sort posframe-completions-list
        (lambda (a b)
          (let ((dir-a (string-suffix-p "/" a))
                (dir-b (string-suffix-p "/" b)))
            (if (eq dir-a dir-b)
                (string-lessp a b)
              (not dir-a)))))
  (let* ((title      (propertize "Completions:\n" 'face 'font-lock-comment-face))
         (candidates (reverse posframe-completions-list))
         (candidates (mapconcat #'identity candidates "\n")))
    (posframe-show (get-buffer-create completions-posframe-buffer)
                   :string (format "%s%s" title candidates)
                   :poshandler #'posframe-completions-poshandler
                   :internal-border-width 5
                   :width (ceiling  (* (frame-width) 0.40))
                   :height (ceiling (* (window-height) 0.8))
                   :border-width 2
                   :border-color (face-foreground 'ansi-color-blue)
                   :accept-focus nil
                   :timeout 1000)))

(defun posframe-completions-delete ()
  "TODO: Docstring."
  (posframe-delete completions-posframe-buffer))

(defun posframe-find-file ()
  "TODO: Docstring."
  (interactive)
  (let* ((file (or (buffer-file-name) ""))
         (dir  (or (file-name-directory file) posframe-default-directory)))
    (posframe-input
     (propertize " find file:" 'face 'posframe-prompt-face)
     `(lambda (input)
        (let ((input (if (or (not input) (string-empty-p input)) ,dir input)))
          (all-completions input #'completion-file-name-table)))
     `(lambda (input)
        (find-file-existing input)))))

(bind-key "C-x C-f" #'posframe-find-file)

(provide 'custom-posframe)

