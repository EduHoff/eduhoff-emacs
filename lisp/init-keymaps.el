;;; -*- lexical-binding: t; -*-

(keymap-global-set "M--" (lambda () (interactive) (insert "—")))
(keymap-global-set "C-c l" #'eduhoff/toggle-spell-language)

;; Multiple cursors
(setq mc/list-file (locate-user-emacs-file ".mc-lists.el"))
(keymap-global-set "C-S-c C-S-c" #'mc/edit-lines)
(keymap-global-set "C->" #'mc/mark-next-like-this)
(keymap-global-set "C-<" #'mc/mark-previous-like-this)
(keymap-global-set "C-c C-<" #'mc/mark-all-like-this)
(keymap-global-set "C-S-<mouse-1>" #'mc/add-cursor-on-click)

(provide 'init-keymaps)
