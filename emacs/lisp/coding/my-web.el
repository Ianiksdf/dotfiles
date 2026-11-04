;;  -*- lexical-binding: t; -*-

(use-package web-mode
  :mode (("\\.html?\\'" . web-mode)
         ("\\.css\\'"   . web-mode))
  :config
  (setq web-mode-markup-indent-offset 2
        web-mode-css-indent-offset 2
        web-mode-code-indent-offset 2
        web-mode-enable-auto-pairing t
        web-mode-enable-css-colorization t))

;; css-mode e built-in, dar poti folosi si scss-mode daca ai nevoie de Sass:
;; (use-package scss-mode :mode "\\.scss\\'")

    ;;; --- JavaScript ---
(add-to-list 'auto-mode-alist '("\\.js\\'"  . js-ts-mode))
(add-to-list 'auto-mode-alist '("\\.mjs\\'" . js-ts-mode))
(setq js-indent-level 2)

    ;;; --- TypeScript / JSX / TSX ---
(add-to-list 'auto-mode-alist '("\\.ts\\'"  . typescript-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))
(add-to-list 'auto-mode-alist '("\\.jsx\\'" . tsx-ts-mode))


(use-package lsp-mode
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook ((js-ts-mode         . lsp-deferred)
         (typescript-ts-mode . lsp-deferred)
         (tsx-ts-mode        . lsp-deferred)
         (web-mode           . lsp-deferred))
  :commands (lsp lsp-deferred)
  :config
  (setq lsp-headerline-breadcrumb-enable t
        lsp-idle-delay 0.2))

(use-package lsp-ui
  :hook (lsp-mode . lsp-ui-mode)
  :config
  (setq lsp-ui-sideline-enable t
        lsp-ui-doc-enable t
        lsp-ui-doc-delay 0.3))


(use-package corfu
  :init (global-corfu-mode)
  :config (setq corfu-auto t
                corfu-auto-delay 0.1))


(use-package apheleia
  :init (apheleia-global-mode t))

(use-package emmet-mode
  :hook ((web-mode . emmet-mode)
         (tsx-ts-mode . emmet-mode)))

(provide 'my-web)
    ;;; web-dev-config.el ends here

