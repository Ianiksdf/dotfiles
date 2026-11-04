;;; my-funcs.el --- Setup for custom functions. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for custom functions
;; _____________________________________________________________
;;
;;; Code:
;;
;; ██████ ▄▄ ▄▄ ▄▄  ▄▄  ▄▄▄▄ ▄▄▄▄▄▄ ▄▄  ▄▄▄  ▄▄  ▄▄  ▄▄▄▄
;; ██▄▄   ██ ██ ███▄██ ██▀▀▀   ██   ██ ██▀██ ███▄██ ███▄▄
;; ██     ▀███▀ ██ ▀██ ▀████   ██   ██ ▀███▀ ██ ▀██ ▄▄██▀


(defun my-toggle-autosave ()
  "Toggles autosave."
  (interactive)
  (auto-save-visited-mode 'toggle)
  (if auto-save-visited-mode
      (message "Auto save is on.")
    (message "Autosave is off.")))



(defun org-agenda-current-week ()
  "Afișează taskurile doar pentru săptămâna curentă."
  (interactive)
  (let ((org-agenda-start-on-weekday 1)
        (org-agenda-span 'week)
        (org-agenda-todo-ignore-scheduled 'future))
    (org-agenda-list)))


(defun my-open-agenda-fullscreen ()
  "Deschide meniul de agendă complet fullscreen."
  (interactive)
  (let ((display-buffer-alist (cons '("^ \\*Agenda Commands\\*"
                                      (display-buffer-same-window)
                                      (inhibit-same-window . nil))
                                    display-buffer-alist))
        (org-agenda-window-setup 'only-window))
    (org-agenda)))



(defun my-org-agenda-back-to-dispatcher ()
  "Return back to agenda commands"
  (interactive)
  (org-agenda-quit)
  (org-agenda))


(defun my/org-agenda-toggle-repeats ()
  "Change tasks perspectives."
  (interactive)
  (setq org-agenda-show-future-repeats
        (cond ((eq org-agenda-show-future-repeats 'next) t)
              ((eq org-agenda-show-future-repeats t) nil)
              (t 'next)))
  (org-agenda-redo))


(with-eval-after-load 'org-agenda
  (define-key org-agenda-mode-map (kbd "C-c r") #'my/org-agenda-toggle-repeats)
  (define-key org-agenda-mode-map (kbd "C-c w") #'org-agenda-current-week))




(provide 'my-funcs)
;;; my-funcs.el ends here -*- lexical-binding: t; -*-
