;;; my-coding.el --- Setup for coding. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for coding
;; _____________________________________________________________
;;
;;; Code:
;;
;;  ▄▄▄▄  ▄▄▄  ▄▄▄▄  ▄▄ ▄▄  ▄▄  ▄▄▄▄   ▄▄▄▄▄▄ ▄▄▄   ▄▄▄  ▄▄     ▄▄▄▄
;; ██▀▀▀ ██▀██ ██▀██ ██ ███▄██ ██ ▄▄     ██  ██▀██ ██▀██ ██    ███▄▄
;; ▀████ ▀███▀ ████▀ ██ ██ ▀██ ▀███▀     ██  ▀███▀ ▀███▀ ██▄▄▄ ▄▄██▀

(use-package lsp-mode
  :straight t)

(use-package helpful
  :straight t
  :bind
  (("C-h f" . helpful-callable)
   ("C-h v" . helpful-variable)
   ("C-h k" . helpful-key)))

(use-package elisp-refs
  :straight t)

(use-package macrostep
  :straight t)

(use-package overseer
  :straight t
  :commands (overseer-test overseer-test-run-all))

(use-package elisp-def
  :straight t)

(use-package elisp-demos
  :straight t
  :after helpful
  :config
  (advice-add 'helpful-update :after #'elisp-demos-advice-helpful-update))

(use-package let-completion
  :straight t)

(use-package highlight-quoted
  :straight t
  :config
  (add-hook 'emacs-lisp-mode-hook 'highlight-quoted-mode))

(use-package buttercup
  :straight t)

(use-package typescript-mode
  :ensure t)

(use-package lsp-mode
  :ensure t
  :config

  (add-hook 'c-mode-hook #'lsp)
  (add-hook 'c++-mode-hook #'lsp)
  (add-hook 'c-or-c++-mode-hook #'lsp)
  (add-to-list 'auto-mode-alist '("\\.h\\'" . c++-mode))

  (add-hook 'js-mode-hook #'lsp)
  (add-hook 'typescript-mode-hook #'lsp)

  (add-hook 'js-ts-mode-hook #'lsp)
  (add-hook 'typescript-ts-mode-hook #'lsp)
  (add-hook 'tsx-ts-mode-hook #'lsp)

  (add-to-list 'auto-mode-alist '("\\.js\\'" . js-mode))
  (add-to-list 'auto-mode-alist '("\\.ts\\'" . typescript-mode))
  (add-to-list 'auto-mode-alist '("\\.tsx\\'" . typescript-mode)))


(use-package rainbow-mode
  :straight t
  :hook
  ((css-mode html-mode web-mode typescript-mode js-mode) . rainbow-mode))

(use-package rainbow-delimiters
  :straight t
  :after evil
  :hook ((org-mode . rainbow-delimiters-mode)
         (prog-mode . rainbow-delimiters-mode))
  :config
  (evil-define-key 'normal 'global (kbd "<leader> t d") 'rainbow-delimiters-mode))

(use-package beacon
  :ensure t
  :config
  (beacon-mode 1))

(use-package vterm-toggle
  :straight t
  :after vterm
  :config
  (setq vterm-toggle-fullscreen-p nil
        vterm-toggle-scope 'project)


  (add-to-list 'display-buffer-alist
               '((lambda (buf-name _) (string-match-p "vterm" buf-name))
                 (display-buffer-reuse-window display-buffer-at-bottom)
                 (window-height . 0.3))))

(add-hook 'vterm-mode-hook
          (lambda ()
            (set (make-local-variable 'buffer-face-mode-face)
                 '(:family "CaskaydiaCove Nerd Font Mono"))
            (buffer-face-mode t)))

;; _____________________________________________________________
;;
;; ▄▄   ▄▄  ▄▄▄  ▄▄▄▄  ▄▄ ▄▄ ▄▄▄▄   ▄▄▄  ▄▄   ▄▄ ▄▄  ▄▄
;; ██▀▄▀██ ██▀██ ██▄█▄ ██▄█▀ ██▀██ ██▀██ ██ ▄ ██ ███▄██
;; ██   ██ ██▀██ ██ ██ ██ ██ ████▀ ▀███▀  ▀█▀█▀  ██ ▀██
;; ______________________________________________________________

(use-package markdown-mode
  :straight t)

(use-package markdown-toc
  :straight t
  :after markdown-mode)

(use-package edit-indirect
  :straight t)

(use-package evil-markdown
  :straight (:host github
                   :repo "Somelauw/evil-markdown")
  :after (evil markdown-mode))

(use-package corfu
  :straight t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.25)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt)
  :config
  (global-corfu-mode 1)
  (corfu-popupinfo-mode 1)
  (define-key corfu-map (kbd "TAB") #'corfu-insert)
  (define-key corfu-map (kbd "<tab>") #'corfu-insert))


;; _____________________________________________________________
;;
;;  ▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄▄  ▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄▄ ▄▄▄▄
;; ██▀▀▀ ██▄██ ██▄▄  ██▀▀▀ ██▄█▀ ██▄▄  ██▄█▄
;; ▀████ ██ ██ ██▄▄▄ ▀████ ██ ██ ██▄▄▄ ██ ██
;; ______________________________________________________________

(use-package flycheck
  :straight t
  :config
  (global-flycheck-mode 1))

(use-package flycheck-popup-tip
  :straight t
  :after flycheck
  :config
  (add-hook 'flycheck-mode-hook 'flycheck-popup-tip-mode))

(use-package consult-flycheck
  :straight t
  :after (consult flycheck))

(use-package flycheck-package
  :straight t
  :hook (emacs-lisp-mode . flycheck-package-setup))


(provide 'my-coding)
;;; my-coding.el ends here -*- lexical-binding: t; -*-
