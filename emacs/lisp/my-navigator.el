;;; my-navigator.el --- Setup for navigations. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for Emacs navigations (goto, consults and other)
;; _____________________________________________________________
;;
;;; Code:
;;
;; ▄█████  ▄▄▄  ▄▄   ▄▄ ▄▄▄▄  ▄▄    ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄▄▄▄▄ ▄▄  ▄▄▄  ▄▄  ▄▄
;; ██     ██▀██ ██▀▄▀██ ██▄█▀ ██    ██▄▄    ██   ██   ██   ██ ██▀██ ███▄██
;; ▀█████ ▀███▀ ██   ██ ██    ██▄▄▄ ██▄▄▄   ██   ██   ██   ██ ▀███▀ ██ ▀██


(use-package vertico
  :straight t
  :config
  (vertico-mode 1)
  (with-eval-after-load 'vertico
    (require 'vertico-directory)
    (define-key vertico-map (kbd "RET")  #'vertico-directory-enter)
    (define-key vertico-map (kbd "DEL")  #'vertico-directory-delete-char)
    (define-key vertico-map (kbd "C-w")  #'vertico-directory-delete-word)
    (define-key vertico-map (kbd "M-DEL") #'vertico-directory-delete-word)))

(use-package orderless
  :straight t
  :config
  (setq completion-styles '(orderless basic)))

(use-package consult
  :straight t)

(use-package embark-consult
  :straight t
  :demand t
  :after (embark consult)
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

(use-package embark
  :straight t)

(use-package wgrep
  :straight t)

(use-package dumb-jump
  :straight t
  :config
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate))

;; ▄█████ ▄▄  ▄▄ ▄▄ ▄▄▄▄  ▄▄▄▄  ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄
;; ▀▀▀▄▄▄ ███▄██ ██ ██▄█▀ ██▄█▀ ██▄▄    ██  ███▄▄
;; █████▀ ██ ▀██ ██ ██    ██    ██▄▄▄   ██  ▄▄██▀

(use-package yasnippet
  :straight t
  :config
  (yas-global-mode 1))

(use-package yasnippet-capf
  :straight t
  :after yasnippet)

(use-package consult-yasnippet
  :straight t
  :after (consult yasnippet))

(use-package auto-yasnippet
  :straight t
  :after yasnippet)

(use-package doom-snippets
  :straight (:host github :repo "doomemacs/snippets")
  :after yasnippet)

;; ▄▄     ▄▄▄▄ ▄▄▄▄     ▄▄▄▄  ▄▄▄  ▄▄   ▄▄ ▄▄▄▄  ▄▄    ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄▄▄▄▄ ▄▄  ▄▄▄  ▄▄  ▄▄
;; ██    ███▄▄ ██▄█▀   ██▀▀▀ ██▀██ ██▀▄▀██ ██▄█▀ ██    ██▄▄    ██   ██   ██   ██ ██▀██ ███▄██
;; ██▄▄▄ ▄▄██▀ ██      ▀████ ▀███▀ ██   ██ ██    ██▄▄▄ ██▄▄▄   ██   ██   ██   ██ ▀███▀ ██ ▀██

(use-package cape
  :straight t)

(use-package bash-completion
  :straight t
  :config
  (bash-completion-setup))

(use-package persp-mode
  :straight t
  :hook (after-init . persp-mode)
  :custom
  (persp-autokill-buffer-on-remove 'kill-weak)
  (persp-nil-hidden t))

(use-package consult-dir
  :straight t)



(provide 'my-navigator)
;;; my-navigator.el ends here -*- lexical-binding: t; -*-
