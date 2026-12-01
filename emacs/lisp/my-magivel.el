;;; my-magivel.el --- Setup for keyboard workflow and magit. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL)
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations vim (keybinds) and magit version control
;;  evil-quick-diff wont be used
;; _____________________________________________________________
;;
;;; Code:
;;
;; ██████ ▄▄ ▄▄ ▄▄ ▄▄      ▄█████  ▄▄▄  ▄▄    ▄▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄▄ ▄▄  ▄▄▄  ▄▄  ▄▄
;; ██▄▄   ██▄██ ██ ██      ██     ██▀██ ██    ██▄▄  ██▀▀▀   ██   ██ ██▀██ ███▄██
;; ██▄▄▄▄  ▀█▀  ██ ██▄▄▄   ▀█████ ▀███▀ ██▄▄▄ ██▄▄▄ ▀████   ██   ██ ▀███▀ ██ ▀██

(use-package evil
  :straight t
  :defer t
  :hook
  (after-init . evil-mode)
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-C-u-delete t
        evil-want-fine-undo t)
  :config
  (evil-set-undo-system 'undo-fu)

  (evil-set-leader 'normal (kbd "SPC"))
  (evil-set-leader 'visual (kbd "SPC"))

  (global-unset-key (kbd "C-s"))
  (define-key global-map (kbd "C-s s") #'isearch-forward)
  (define-key global-map (kbd "C-s [") #'previous-buffer)
  (define-key global-map (kbd "C-s ]") #'next-buffer)
  (evil-define-key '(normal motion) org-agenda-mode-map (kbd "Q") 'my-org-agenda-back-to-dispatcher)

  (evil-define-key '(normal visual motion insert emacs) 'global ;; 'Buffer_keybinds'
    (kbd "C-s s") #'isearch-forward
    (kbd "C-s [") #'previous-buffer
    (kbd "C-s ]") #'next-buffer)

  (evil-define-key 'normal 'global
    (kbd "] b") 'switch-to-next-buffer
    (kbd "[ b") 'switch-to-prev-buffer
    (kbd "<leader> b i") 'consult-buffer
    (kbd "<leader> b b") 'ibuffer
    (kbd "<leader> b d") 'kill-current-buffer
    (kbd "<leader> b k") 'kill-current-buffer
    (kbd "<leader> b x") 'kill-current-buffer
    (kbd "<leader> b s") 'save-buffer
    (kbd "<leader> b l") 'consult-buffer
    (kbd "<leader> SPC") 'consult-buffer)

  (evil-define-key 'normal 'global ;; 'Grep'
    (kbd "<leader> s g") 'consult-grep
    (kbd "<leader> s G") 'consult-git-grep)

  ;; Project
  (evil-define-key 'normal 'global
    (kbd "<leader> p b") 'consult-project-buffer
    (kbd "<leader> p p") 'project-switch-project
    (kbd "<leader> p f") 'project-find-file
    (kbd "<leader> p g") 'project-find-regexp
    (kbd "<leader> p k") 'project-kill-buffers
    (kbd "<leader> p D") 'project-dired)

  (evil-define-key 'normal 'global ;; 'Window-manipulation'
    (kbd "C-c w |") #'split-window-right
    (kbd "C-c w -") #'split-window-below
    (kbd "C-c w 3") #'delete-other-windows
    (kbd "C-c w q") #'delete-window
    (kbd "C-c w l") #'windmove-right
    (kbd "C-c w h") #'windmove-left
    (kbd "C-c w j") #'windmove-down
    (kbd "C-c w k") #'windmove-up)

  (evil-define-key 'normal 'global
    (kbd "<leader> s G") 'consult-git-grep
    (kbd "<leader> s r") 'consult-ripgrep
    (kbd "<leader> s h") 'consult-info
    (kbd "<leader> /") 'consult-line
    (kbd "<leader> s f") 'consult-find)

  (evil-define-key 'normal 'global
    (kbd "<leader> p n") 'persp-switch
    (kbd "<leader> p k") 'persp-kill
    (kbd "<leader> p r") 'persp-rename
    (kbd "<leader> p l") 'persp-next
    (kbd "<leader> p h") 'persp-switch)

  (evil-define-key 'normal 'global
    (kbd "<leader> x x") 'consult-flymake
    (kbd "<leader> x d") 'dired
    (kbd "<leader> x j") 'dired-jump
    (kbd "<leader> x f") 'find-file
    (kbd "] d") 'flymake-goto-next-error
    (kbd "[ d") 'flymake-goto-prev-error)

  (evil-define-key 'normal 'global ;; 'Magit'
    (kbd "<leader> g g") 'magit-status
    (kbd "<leader> g l") 'magit-log-current
    (kbd "<leader> g d") 'magit-dispatch
    (kbd "<leader> g D") 'diff-hl-show-hunk
    (kbd "<leader> g b") 'vc-annotate)

  (evil-define-key 'normal 'global
    (kbd "] c") 'diff-hl-next-hunk
    (kbd "[ c") 'diff-hl-previous-hunk
    (kbd "<leader> P") 'consult-yank-from-kill-ring
    (kbd "<leader> .") 'embark-act
    (kbd "<leader> u") 'vundo
    (kbd "gd") 'dumb-jump-go
    (kbd "gb") 'dumb-jump-back))

(use-package evil-collection
  :after evil
  :straight t
  :config
  (evil-collection-init))

(use-package which-key
  :straight t
  :config
  (which-key-mode 1))

(use-package goto-chg
  :straight t
  :bind
  (("C-." . goto-last-change)
   ("C-," . goto-last-change-reverse)))

(use-package evil-anzu
  :straight t
  :after (evil)
  :config
  (global-anzu-mode 1))

(use-package evil-goggles
  :straight t
  :after (evil)
  :config
  (evil-goggles-mode 1))

(use-package evil-args
  :straight t
  :after (evil))

(use-package evil-easymotion
  :ensure t
  :after (evil)e@
  :config
  (evil-easymotion-mode 1))

(use-package avy
  :straight t)

(use-package evil-embrace
  :straight t
  :after (evil))

(use-package embrace
  :straight t)

(use-package expand-region
  :straight t)

(use-package evil-surround
  :straight t
  :after (evil)
  :config
  (evil-surround-mode 1))

(use-package evil-escape
  :straight t
  :after (evil)
  :config
  (evil-escape-mode 1))

(use-package evil-exchange
  :straight t
  :after (evil))

(use-package evil-indent-plus
  :straight t
  :after (evil))

(use-package evil-lion
  :straight t
  :after (evil))

(use-package evil-nerd-commenter
  :straight t
  :after (evil))

(use-package evil-numbers
  :straight t
  :after (evil))

(use-package shift-number
  :straight t)

(use-package evil-snipe
  :straight t
  :after (evil)
  :config
  (evil-snipe-mode 1))

(use-package evil-textobj-anyblock
  :straight t
  :after (evil))

(use-package evil-traces
  :straight t
  :after (evil)
  :config
  (evil-traces-mode 1))

(use-package evil-visualstar
  :straight t
  :after (evil)
  :config
  (global-evil-visualstar-mode))

(use-package exato
  :straight t
  :after (evil))

(use-package evil-vimish-fold
  :straight t
  :after(evil))

(use-package vimish-fold
  :straight t)

;; ▄▄   ▄▄  ▄▄▄   ▄▄▄▄ ▄▄ ▄▄▄▄▄▄
;; ██▀▄▀██ ██▀██ ██ ▄▄ ██   ██
;; ██   ██ ██▀██ ▀███▀ ██   ██

(use-package magit
  :straight t
  :defer t
  :commands (magit-status magit-log-current magit-dispatch)
  :config
  (setq magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1)
  (add-hook 'git-commit-post-finish-hook 'magit))

(use-package diff-hl
  :straight t
  :config
  (global-diff-hl-mode 1))

(use-package git-timemachine
  :straight t
  :after (transient)
  :commands (git-timemachine))

(use-package git-modes
  :straight t)

(use-package browse-at-remote
  :straight t)

(use-package orgit
  :straight t
  :after (org magit))

(provide 'my-magivel)
;;; my-magivel.el ends here -*- lexical-binding: t; -*-
