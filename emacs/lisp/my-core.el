;;; my-core.el --- Setup for core settings. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for Emacs core settings
;; _____________________________________________________________
;;
;;; Code:
;;
;; ██████ ▄▄   ▄▄  ▄▄▄   ▄▄▄▄  ▄▄▄▄   ▄█████  ▄▄▄  ▄▄▄▄  ▄▄▄▄▄   ▄█████ ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄  ▄▄  ▄▄▄▄  ▄▄▄▄
;; ██▄▄   ██▀▄▀██ ██▀██ ██▀▀▀ ███▄▄   ██     ██▀██ ██▄█▄ ██▄▄    ▀▀▀▄▄▄ ██▄▄    ██     ██   ██ ███▄██ ██ ▄▄ ███▄▄
;; ██▄▄▄▄ ██   ██ ██▀██ ▀████ ▄▄██▀   ▀█████ ▀███▀ ██ ██ ██▄▄▄   █████▀ ██▄▄▄   ██     ██   ██ ██ ▀██ ▀███▀ ▄▄██▀

(push '(fullscreen . maximized) default-frame-alist)
(setq persp-auto-resume-time -1)
(setq inhibit-startup-message t)
(add-to-list 'default-frame-alist '(font . "DejaVu Sans Mono-12"))
(setq use-package-compute-statistics t)
(setq frame-inhibit-implied-resize t)
(xterm-mouse-mode 1)

;; Emasc Default settings
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
(display-battery-mode t)
(global-display-line-numbers-mode 'relative)
(setq display-time-day-and-date t)
(display-time-mode 1)
(pixel-scroll-precision-mode 1)

(setq ring-bell-function 'ignore)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)
(column-number-mode 1)
(setq tab-always-indent nil)
(electric-indent-mode -1)

(setq-default tab-width 4)
(setq-default indent-tabs-mode t)
(setq c-basic-offset 4)
(global-auto-revert-mode 1)

;; Turn off warnings
(setq create-lockfiles nil)

(with-eval-after-load 'projectile
  (setq projectile-cache-file (expand-file-name "projectile.cache" user-emacs-directory)))

;; ▄▄▄▄▄ ▄▄   ▄▄  ▄▄▄   ▄▄▄▄  ▄▄▄▄    ▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄  ▄▄      ▄▄ ▄▄ ▄▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄  ▄▄ ▄▄  ▄▄ ▄▄▄▄   ▄▄▄▄
;; ██▄▄  ██▀▄▀██ ██▀██ ██▀▀▀ ███▄▄   ██▀▀▀   ██   ██▄█▄ ██      ██▄█▀ ██▄▄  ▀███▀ ██▄██ ██ ███▄██ ██▀██ ███▄▄
;; ██▄▄▄ ██   ██ ██▀██ ▀████ ▄▄██▀   ▀████   ██   ██ ██ ██▄▄▄   ██ ██ ██▄▄▄   █   ██▄█▀ ██ ██ ▀██ ████▀ ▄▄██▀

(global-set-key (kbd "C-x t n") #'tab-new)
(global-set-key (kbd "C-x t k") #'tab-close)
(global-set-key (kbd "C-x t o") #'tab-next)
(global-set-key (kbd "C-x t p") #'tab-previous)
(global-set-key (kbd "C-=") 'text-scale-increase)
(global-set-key (kbd "C--") 'text-scale-decrease)

;; ─────────────────── Base Options ──────────────────
(setq backup-directory-alist '(("." . "~/.config/emacs/backups")))
(setq backup-by-copying t)

(use-package better-jumper
  :config
  (better-jumper-mode 1))

(use-package general
  :config
  (general-define-key
   "C-c f" 'find-file))

(use-package focus
  :straight t)

(use-package gcmh
  :config
  (gcmh-mode 1))


(use-package marginalia
  :straight t
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  :init
  (marginalia-mode 1))


;; ─────────────────── Other Stuff ──────────────────

(use-package quickrun
  :straight t
  :commands (quickrun quickrun-region quickrun-shell))

(use-package eros
  :straight t
  :config
  (eros-mode 1))

(use-package request
  :straight t)

(use-package link-hint
  :straight t)

;; ─────────────────── Emacs Hooks ────────────────────────────────

(add-hook 'server-after-make-frame-hook
          (lambda ()
            (when (fboundp 'dashboard-open)
              (dashboard-open))))

(add-hook 'dired-mode-hook
          (lambda ()
            (when (fboundp 'treemacs-select-window)
              (treemacs-select-window))))

(add-hook 'emacs-lisp-mode-hook #'flymake-mode)



(provide 'my-core)
;;; my-core.el ends here -*- lexical-binding: t; -*-
