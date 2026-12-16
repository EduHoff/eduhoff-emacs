;;; -*- lexical-binding: t; -*-

(setq ispell-program-name "hunspell")
(setq ispell-dictionary "pt_BR")
(setq ispell-personal-dictionary
      (expand-file-name "dicionario-pt_BR.dic" user-emacs-directory))
(unless (file-exists-p ispell-personal-dictionary)
  (write-region "" nil ispell-personal-dictionary))

(add-hook 'text-mode-hook #'flyspell-mode)
(add-hook 'prog-mode-hook #'flyspell-prog-mode)

(defun eduhoff/toggle-spell-language ()
  "Toggle the spell-check dictionary for the current buffer between pt_BR and en_US."
  (interactive)
  (let ((next-dict (if (string= (or ispell-local-dictionary ispell-dictionary) "pt_BR")
                       "en_US"
                     "pt_BR")))
    (ispell-change-dictionary next-dict)
    (when (bound-and-true-p flyspell-mode)
      (flyspell-buffer))
    (message "Spell-check dictionary switched to: %s" next-dict)))

(provide 'init-spell)
