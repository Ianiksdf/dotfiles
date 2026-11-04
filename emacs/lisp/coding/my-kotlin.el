;;  -*- lexical-binding: t; -*-

(use-package kotlin-mode
  :ensure t
  :after (lsp-mode dap-mode)
  :hook (kotlin-mode . lsp)
  :config
  (require 'dap-kotlin)
  ;; Asigură-te că calea către debug adapter este setată corect
  (setq lsp-kotlin-debug-adapter-path (or (executable-find "kotlin-debug-adapter") "")))

(use-package company
  :ensure t
  :init
  (global-company-mode)
  :custom
  (company-idle-delay 0)
  (company-echo-delay 0)
  (company-minimum-prefix-length 1)
  :bind
  ([(control return)] . company-complete))

(use-package lsp-mode
  :ensure t
  :commands lsp
  :bind
  ("M-RET" . lsp-execute-code-action))

(use-package lsp-ui
  :ensure t
  :after lsp-mode
  :custom
  (lsp-ui-sideline-show-code-actions t)
  (lsp-ui-doc-position 'at-point))

(use-package lsp-treemacs
  :ensure t
  :after lsp-mode
  :config
  (lsp-treemacs-sync-mode 1))

(use-package dap-mode
  :ensure t
  :after lsp-mode
  :init
  (dap-auto-configure-mode))

(provide 'my-kotlin)
