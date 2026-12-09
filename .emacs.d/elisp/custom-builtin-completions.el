;; -*- lexical-binding: t; -*-

(use-package minibuffer
  :ensure nil
  :config
  ;; Do not inform me about the default keybindings to select a
  ;; candidate.
  (setq completion-show-help nil)

  ;; Do not print messages in the echo area that pertain to
  ;; completion---those are distracting.
  (setq completion-show-inline-help nil)

  ;; Show useful annotations in various minibuffer prompts (though the
  ;; `marginalia' package greatly improves this).
  (setq completions-detailed t)

  ;; Do not use rows and columns for completions: a single vertical
  ;; list is easier to follow.
  (setq completions-format 'one-column)

  ;; Put an upper limit to the Completions window, so that it does not
  ;; disorient me.
  (setq completions-max-height 12)

  ;; Rely on previous inputs to surface candidates towards the top of
  ;; the list (enable the built-in `savehist-mode' to persist
  ;; history).
  (setq completions-sort 'historical)

  ;; Show the Completions buffer if I hit TAB but there is no unique match yet.
  (setq completion-auto-help t)

  ;; Never switch to the Completions buffer when I type TAB, because I
  ;; want to select candidates while the minibuffer is still in focus,
  ;; per `minibuffer-visible-completions'.  This has the advantage of
  ;; auto-updating the completions as I type.
  (setq completion-auto-select nil
        minibuffer-visible-completions t)

  ;; Those two are also relevant for the `completion-category-overrides', which I
  ;; cover elsewhere in this article.
  (setq completion-eager-display t)
  (setq completion-eager-update t)

  ;; Pattern-matching styles to interpret our input in every context.
  (setq completion-styles '(basic substring initials flex))

  ;; An exception to the above for the `file' category, where we
  ;; specifically want to use the `partial-completion' style:
  (setq completion-category-overrides
        '((file . ((styles partial-completion)))))

  (setq tab-always-indent 'complete)

  (global-completion-preview-mode t)
  
  (define-key minibuffer-local-completion-map (kbd "SPC") 'self-insert-command)

  (add-hook 'completion-list-mode-hook #'(lambda ()
                                           (setq-local header-line-format nil)
                                           (setq-local mode-line-format nil)
                                           )))

(provide 'custom-builtin-completions)
;;; custom-builtin-completions.el ends here
