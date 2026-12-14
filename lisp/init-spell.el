;;; -*- lexical-binding: t; -*-

(setq ispell-program-name "hunspell")
(setq ispell-dictionary "pt_BR")
(setq ispell-personal-dictionary
      (expand-file-name "dicionario-pt_BR.dic" user-emacs-directory))
(unless (file-exists-p ispell-personal-dictionary)
  (write-region "" nil ispell-personal-dictionary))

(add-hook 'org-mode-hook #'flyspell-mode)

(provide 'init-spell)
