;;; -*- lexical-binding: t; -*-

(add-hook 'org-mode-hook #'visual-line-mode)

(with-eval-after-load 'ox-latex
  (setq org-latex-pdf-process
        '("%latex -interaction nonstopmode -output-directory %o %f >/dev/null 2>&1"
          "%latex -interaction nonstopmode -output-directory %o %f >/dev/null 2>&1"
          "%latex -interaction nonstopmode -output-directory %o %f")))

(provide 'init-org)
