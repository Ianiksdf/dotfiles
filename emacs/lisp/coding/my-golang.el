(use-package go-ts-mode
  :ensure nil
  :mode ("\\.go\\'" . go-ts-mode)
  :init
  (add-to-list 'auto-mode-alist '("/go\\.mod\\'" . go-mod-ts-mode))

  (when (fboundp 'go-work-ts-mode)
    (add-to-list 'auto-mode-alist '("/go\\.work\\'" . go-work-ts-mode)))

  :config
  (add-hook 'go-ts-mode-hook #'lsp-deferred))

(use-package gorepl-mode
  :ensure t
  :commands gorepl-run-load-current-file)
