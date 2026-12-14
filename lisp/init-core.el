;;; -*- lexical-binding: t; -*-

;; Interface
(tool-bar-mode 0)
(menu-bar-mode 0)
(setq inhibit-startup-screen t)
(setq use-dialog-box nil)

;; Relative line numbering
(setq display-line-numbers-type 'relative)
(add-hook 'text-mode-hook #'display-line-numbers-mode)
(add-hook 'conf-mode-hook #'display-line-numbers-mode)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; History, recent files, and automatic reloading
(recentf-mode 1)
(setq history-length 25)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)

;; Keeps backups (~) and auto-saves (#...#) outside the project folder
(let ((backup-dir (expand-file-name "var/backups/" user-emacs-directory))
      (autosave-dir (expand-file-name "var/auto-saves/" user-emacs-directory)))
  (make-directory backup-dir t)
  (make-directory autosave-dir t)
  (setq backup-directory-alist `(("." . ,backup-dir)))
  (setq auto-save-file-name-transforms `((".*" ,autosave-dir t))))

(provide 'init-core)
