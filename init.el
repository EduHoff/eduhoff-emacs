;;; -*- lexical-binding: t; -*-
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror)

(package-initialize)
(package-install-selected-packages t)

(require 'evil)
(evil-mode 1)

(load-theme 'dracula t)

(tool-bar-mode)
(menu-bar-mode)
