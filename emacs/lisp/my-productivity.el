;;; my-productivity.el --- Setup for reading and writing tools. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for reading tools, org stuff and treemacs
;; _____________________________________________________________
;;
;;; Code:
;;
;; █████▄  ▄▄▄▄▄  ▄▄▄  ▄▄▄▄  ▄▄ ▄▄  ▄▄  ▄▄▄▄   ▄▄▄▄▄▄ ▄▄▄   ▄▄▄  ▄▄     ▄▄▄▄
;; ██▄▄██▄ ██▄▄  ██▀██ ██▀██ ██ ███▄██ ██ ▄▄     ██  ██▀██ ██▀██ ██    ███▄▄
;; ██   ██ ██▄▄▄ ██▀██ ████▀ ██ ██ ▀██ ▀███▀     ██  ▀███▀ ▀███▀ ██▄▄▄ ▄▄██▀

;; Asociază diverse formate de documente cu doc-view-mode
(add-to-list 'auto-mode-alist '("\\.pdf\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.djvu\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.epub\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.cbz\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.docx?\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.odt\\'" . doc-view-mode))

(use-package smartparens
  :straight t
  :config
  (smartparens-global-mode 1))

(use-package pdf-tools
  :defer t
  :commands (pdf-loader-install)
  :mode ("\\.pdf\\'" . pdf-view-mode)
  :bind (:map pdf-view-mode-map
              ("t" . pdf-outline)
              ("j" . pdf-view-next-line-or-next-page)
              ("k" . pdf-view-previous-line-or-previous-page)
              ("C-=" . pdf-view-enlarge)
              ("C--" . pdf-view-shrink))

  :init (pdf-loader-install)
  :custom
  (pdf-view-display-size 'fit-width)
  (pdf-annot-activate-created-annotations t "automatically annotate highlights")

  :config
  (setq pdf-view-resize-factor 1.1)
  (setq pdf-view-use-scaling t)
  (define-key pdf-view-mode-map (kbd "C-s") 'isearch-forward)

  (add-hook 'pdf-view-mode-hook (lambda () (display-line-numbers-mode -1)))
  (add-hook 'pdf-view-mode-hook #'pdf-view-midnight-minor-mode))

(defun pdf-view-book-mode-toggle ()
  "Commutes between .pdf styles."
  (interactive)
  (if (one-window-p)
      (progn
        (pdf-view-fit-page-to-window)
        (split-window-right)
        (other-window 1)
        (pdf-view-next-page 1)
        (pdf-view-fit-page-to-window)
        (other-window -1)
        (message "Book style activated."))
    (delete-other-windows)
    (pdf-view-fit-page-to-window)
    (message "Book style deactivated.")))

(defun pdf-view-book-next-page ()
  "Avansează cu 2 pagini în ambele ferestre."
  (interactive)
  (pdf-view-next-page 2)
  (other-window 1)
  (pdf-view-next-page 2)
  (other-window -1))

(defun pdf-view-book-prev-page ()
  "Revine cu 2 pagini în ambele ferestre."
  (interactive)
  (pdf-view-previous-page 2)
  (other-window 1)
  (pdf-view-previous-page 2)
  (other-window -1))

(use-package nov
  :ensure t
  :defer t
  :mode ("\\.epub\\'" . nov-mode)
  :config
  (setq nov-text-width 170))
(setq redisplay-dont-pause t) ; Force complete redraws before handling next events

(use-package dash
  :straight t)

(use-package dtrt-indent
  :straight t
  :config
  (dtrt-indent-global-mode 1))

(use-package ws-butler
  :straight t
  :config
  (ws-butler-global-mode 1))

(use-package diredfl
  :straight t
  :config
  (diredfl-global-mode 1)
  :custom
  (dired-listing-switches "-agho --group-directories-first --time-style=long-iso")
  (dired-recursive-copies 'always)
  (dired-recursive-deletes 'top)
  (delete-by-moving-to-trash t)
  :config
  (put 'dired-find-alternate-file 'disabled nil))

(use-package projectile
  :straight t
  :init
  (setq projectile-switch-project-action #'projectile-dired)
  (setq projectile-project-search-path nil)
  (setq projectile-auto-discover nil)
  :hook (after-init . projectile-mode))

(use-package undo-fu
  :straight t)

(use-package undo-fu-session
  :straight t
  :config
  (undo-fu-session-global-mode 1))

(use-package vundo
  :straight t)

;;_____________________________________________________________________________________________________
;;_
;; ██████ ▄▄▄▄  ▄▄▄▄▄ ▄▄▄▄▄ ▄▄   ▄▄  ▄▄▄   ▄▄▄▄  ▄▄▄▄
;;   ██   ██▄█▄ ██▄▄  ██▄▄  ██▀▄▀██ ██▀██ ██▀▀▀ ███▄▄
;;   ██   ██ ██ ██▄▄▄ ██▄▄▄ ██   ██ ██▀██ ▀████ ▄▄██▀                                                  ;;
;;______________________________________________________________________________________________________


(use-package treemacs
  :straight t
  :defer t
  :config
  (setq treemacs-persist-file nil)

  (setq treemacs-width 30)
  (setq treemacs-is-never-other-window t)
  (setq treemacs-show-hidden-files t)

  (treemacs-filewatch-mode 1)
  (treemacs-follow-mode -1)
  :bind
  (:map global-map
        ("C-c t t" . treemacs)
        ("C-c t a" . treemacs-add-project-to-workspace)
        ("C-c t d" . treemacs-remove-project-from-workspace)
        ("C-c t f" . treemacs-find-file)
        ("C-c t s" . treemacs-select-window)
        ("C-c t r" . treemacs-refresh)
        ("C-c t w" . treemacs-switch-workspace)))

(use-package treemacs-nerd-icons
  :straight t
  :config (treemacs-load-theme "nerd-icons"))

(use-package treemacs-evil
  :straight t
  :after (treemacs evil))

(use-package treemacs-projectile
  :straight t
  :after (treemacs projectile))

;;______________________________________________________________________________________________________
;;
;; ▄████▄ ▄▄▄▄   ▄▄▄▄   ▄▄   ▄▄  ▄▄▄  ▄▄▄▄  ▄▄▄▄▄    ▄▄▄▄ ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄   ▄▄▄▄
;; ██  ██ ██▄█▄ ██ ▄▄   ██▀▄▀██ ██▀██ ██▀██ ██▄▄    ███▄▄ ██▄▄    ██   ██ ██ ██▄█▀ ███▄▄
;; ▀████▀ ██ ██ ▀███▀   ██   ██ ▀███▀ ████▀ ██▄▄▄   ▄▄██▀ ██▄▄▄   ██   ▀███▀ ██    ▄▄██▀
;;
;;______________________________________________________________________________________________________

(use-package org
  :ensure t
  :mode ("\\.org\\'" . org-mode)
  :hook (org-mode . org-indent-mode)
  :config
  (require 'org-tempo)
  (setq org-directory "~/Documents/org-agenda/")
  (setq org-default-notes-file (expand-file-name "inbox.org" org-directory))


  (setq org-startup-folded nil
        org-hide-emphasis-markers t
        org-ellipsis " ⤵"
        org-pretty-entities t)
  (setq org-use-sub-superscripts ' {})


  (setq org-src-tab-acts-natively t
        org-src-preserve-indentation t
        org-src-fontify-natively t
        org-edit-src-content-indentation 0
        org-confirm-babel-evaluate nil
        org-return-follows-link t
        org-log-done 'time)

  (setq org-log-done 'time))


(use-package org-modern
  :ensure t
  :hook
  (org-mode . org-modern-mode)
  :config
  (setq org-modern-star '("◉" "○" "✸" "✿"))
  (setq org-modern-list '((?- . "•")
                          (?+ . "◦")
                          (?* . "◆")))

  (setq org-modern-table nil)

  (setq org-modern-list '((?+ . "◦")
                          (?- . "–")
                          (?* . "•")))

  (setq org-modern-checkbox '((?X . "\uf14a")
                              (?- . "\uf146")
                              (?\s . "\uf096"))))

(use-package org-contrib
  :straight t
  :after org)

(use-package focus
  :straight t)

(use-package evil-org
  :straight t
  :after (evil-org)
  :config
  (add-hook 'org-mode-hook 'evil-org-mode))

(use-package org-noter
  :straight t
  :defer t
  :commands org-noter
  :after (:any org pdf-tools nov)
  :custom
  (org-noter-notes-window-location 'horizontal-split)
  (org-noter-always-create-frame nil)
  (org-noter-hide-other nil)
  (org-noter-kill-frame-at-session-end t)
  (org-noter-default-notes-file-names '("notes.org"))
  (org-noter-notes-search-path '("~/Documents/org-roam/")))

(use-package ob-async
  :straight t
  :after org)

(use-package htmlize
  :straight t)

(use-package ox-clip
  :straight t
  :after org)

(use-package toc-org
  :straight t
  :hook (org-mode . toc-org-enable))

(use-package org-cliplink
  :straight t
  :after org)

(use-package org-roam
  :straight t
  :defer t
  :init
  (setq org-roam-v2-ack t)
  :custom
  (org-roam-directory (file-truename "~/Documents/org-roam/"))
  (org-roam-completion-everywhere t)
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture))
  :config
  (org-roam-db-autosync-mode)
  (setq org-roam-node-display-template
        (concat "${title:150} "
                (propertize "${tags:100}" 'face 'org-tag))))

(add-to-list 'display-buffer-alist
             '("\\*org-roam\\*"
               (display-buffer-in-direction)
               (direction . right)
               (window-width . 0.33)
               (window-height . fit-window-to-buffer)))

(setq org-link-frame-setup
      '((vm . vm-visit-folder-other-frame)
        (vm-imap . vm-visit-imap-folder-other-frame)
        (gnus . gnus-other-frame)
        (file . find-file)
        (wl . wl-other-frame)))

(use-package consult-org-roam
  :straight t
  :after org-roam
  :config
  (consult-org-roam-mode 1)
  (setq consult-org-roam-buffer-after-buffers t))

(use-package org-roam-ui
  :straight t
  :after org-roam
  :bind ("C-c n g" . org-roam-ui-mode)
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-page t))

(use-package org-transclusion
  :straight t
  :after org
  :bind (("C-c n t" . org-transclusion-mode)))

(use-package org-timeblock
  :straight t
  :after org-agenda
  :bind (:map org-agenda-mode-map
              ("C-c t" . org-timeblock)))

(use-package ob-mermaid
  :straight t
  :after org
  :config
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((mermaid . t))))

;; ______________________________________________________________________________________________________
;;
;; ▄████▄ ▄▄▄▄   ▄▄▄▄    ▄▄▄   ▄▄▄▄ ▄▄▄▄▄ ▄▄  ▄▄ ▄▄▄▄   ▄▄▄     ▄▄▄▄ ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄   ▄▄▄▄
;; ██  ██ ██▄█▄ ██ ▄▄   ██▀██ ██ ▄▄ ██▄▄  ███▄██ ██▀██ ██▀██   ███▄▄ ██▄▄    ██   ██ ██ ██▄█▀ ███▄▄
;; ▀████▀ ██ ██ ▀███▀   ██▀██ ▀███▀ ██▄▄▄ ██ ▀██ ████▀ ██▀██   ▄▄██▀ ██▄▄▄   ██   ▀███▀ ██    ▄▄██▀
;;
;; ______________________________________________________________________________________________________

(setq org-agenda-scheduled-leaders
      '(" Scheduled:  " "Sched.%2dx: "))

(setq org-agenda-deadline-leaders
      '(" Deadline:   " " In %2dd:     " "%2dd ago:    "))

(setq org-agenda-prefix-format
      '((agenda . "  %-0i %-11t%-10s")
        (todo   . "")
        (tags   . "  %i %-12:c")
        (search . "  %i %-12:c")))

(setq org-agenda-deadline-faces
      '((1.0 . org-warning)
        (0.5 . org-upcoming-deadline)
        (0.0 . org-upcoming-distant-deadline)))

(setq org-journal-dir "~/Documents/org-agenda/journal/"
      org-journal-date-format "%B %d, %Y (%A)"
      org-journal-file-format "%Y-%m-%d.org")

(setq org-todo-keywords
      '((sequence "TODO" "|" "DONE")
        (sequence "HOMEWORK" "BUG" "NEXT" "|" "DONE")
        (sequence "|" "CANCELED")))

(setq org-agenda-use-time-grid nil)

(setq org-agenda-time-grid
      '((daily today require-timed)
        ()
        ""
        ""))

(setq org-capture-templates
      '(
        ("i" "Inbox" entry
         (file+headline "~/Documents/org-agenda/inbox.org" "Inbox")
         "* %^{Title}\n:PROPERTIES:\n:CREATED: %U\n:END:\n%?")

        ("t" "Todo" entry
         (file "~/Documents/org-agenda/todo.org")
         "* TODO %^{Task}\n:PROPERTIES:\n:CREATED: %U\n:END:\n%?")

        ("e" "Event" entry
         (file+headline "~/Documents/org-agenda/calendar.org" "Events")
         "* %^{Event}\nSCHEDULED: %^{Date}T\n:PROPERTIES:\n:CREATED: %U\n:END:\n%?")

        ("p" "Project" entry
         (file+headline "~/Documents/org-agenda/projects.org" "Projects")
         "* PROJ %^{Project}\n:PROPERTIES:\n:CREATED: %U\n:END:\n** TODO %?")

        ("a" "Idea" entry
         (file+headline "~/Documents/org-agenda/ideas.org" "Ideas")
         "* IDEA %^{Idea}\n:PROPERTIES:\n:CREATED: %U\n:CAPTURED: %a\n:END:\n%?")

        ("b" "Bookmark" entry
         (file+headline "~/Documents/org-agenda/bookmarks.org" "Bookmarks")
         "* [[%^{URL}][%^{Title}]]\n:PROPERTIES:\n:CREATED: %U\n:TAGS: %(org-capture-bookmark-tags)\n:END:\n"
         :empty-lines 0)

        ("c" "Contact" entry
         (file+headline "~/Documents/org-agenda/contacts.org" "Contacts")
         "* %^{Name}

         :PROPERTIES:
         :CREATED: %U
         :CAPTURED: %a
         :EMAIL: %^{Email}
         :PHONE: %^{Phone}
         :BIRTHDAY: %^{Birthday}u
         :LOCATION: %^{Address}
         :LAST_CONTACTED: %U
         :END:

         ** Communications
         ** Notes
         %?")

        ("n" "Note" entry
         (file+headline "~/Documents/org-agenda/notes.org" "Notes")
         "* [%<%Y-%m-%d %a>] %^{Title}\n:PROPERTIES:\n:CREATED: %U\n:CAPTURED: %a\n:END:\n%?"
         :prepend t)))

(setq org-agenda-files
      '("~/Documents/org-agenda/inbox.org"
        "~/Documents/org-agenda/todo.org"
        "~/Documents/org-agenda/deadlines.org"
        "~/Documents/org-agenda/projects.org"
        "~/Documents/org-agenda/calendar.org"))

(setq org-agenda-todo-list-sublevels t)
(setq org-attach-id-dir "~/Documents/org-agenda/.attach/"
      org-attach-store-link-p 'attached
      org-attach-auto-tag "ATTACH"
      org-startup-with-inline-images t
      org-image-actual-width nil)

(setq org-use-fast-todo-selection 'prefix)
(setq org-agenda-show-log nil)
(setq org-agenda-skip-deadline-prewarning-if-scheduled t)
(setq org-agenda-todo-list-sublevels t)
(setq org-agenda-skip-scheduled-if-done t)
(setq org-agenda-skip-deadline-if-done t)

(setq org-agenda-block-separator ? )

(setq org-agenda-show-all-dates t)
(setq org-agenda-use-time-grid nil)
(setq org-agenda-compact-blocks t)
(setq org-agenda-block-separator nil)
(setq org-agenda-tags-column -87)
(setq org-agenda-span 10)
(setq org-agenda-start-on-weekday nil)


(setq org-agenda-use-time-grid nil)

(setq org-agenda-block-separator ?=)


(setq org-agenda-remove-times-when-in-prefix nil)

(use-package org-super-agenda
  :straight t
  :after org-agenda
  :init
  (org-super-agenda-mode 1))

(setq org-agenda-show-future-repeats 'next)


(setq org-agenda-custom-commands
      '(("p" "Planning"
         ((tags-todo "+@planning"
                     ((org-agenda-overriding-header "Planning Tasks")))
          (tags-todo "-{.*}"
                     ((org-agenda-overriding-header "Untagged Tasks")))
          (todo ".*" ((org-agenda-files '("~/Notes/Inbox.org"))
                      (org-agenda-overriding-header "Unprocessed Inbox Items")))))

        ("d" "Daily Agenda"
         ((agenda ""
                  ((org-agenda-span 'day)
                   (org-deadline-warning-days 7)
                   (org-super-agenda-groups
                    '((:name "Default Taks"
                             :time-grid t
                             :order 1)
                      (:name "================================================================================\n\nDeadlines & Reminders"
                             :anything t
                             :order 2)))))
          (tags-todo "+PRIORITY=\"A\""
                     ((org-agenda-overriding-header "\nHigh Priority Tasks")))))

        ("w" "Weekly Review"
         ((agenda ""
                  ((org-agenda-overriding-header "Completed Tasks")
                   (org-agenda-skip-function '(org-agenda-skip-entry-if 'nottodo 'done))
                   (org-agenda-span 'week)))
          (agenda ""
                  ((org-agenda-overriding-header "Unfinished Scheduled Tasks")
                   (org-agenda-skip-function '(org-agenda-skip-entry-if 'todo 'done))
                   (org-agenda-span 'week)))))

        ("r" "Agenda curat  (cu separator)"
         ((agenda ""
                  ((org-agenda-span 10)
                   (org-deadline-warning-days 7)
                   (org-super-agenda-groups
                    '((:name "Default Taks"
                             :time-grid t
                             :order 1)
                      (:name "================================================================================\n\nDeadlines"
                             :and (:deadline future :not (:time-grid t))
                             :order 3)
                      (:name "Deadline-uri"
                             :deadline today
                             :order 4)
                      (:name "Restul"
                             :anything t
                             :order 99)))))))

        ))

(with-eval-after-load 'org-agenda
  (define-key org-agenda-mode-map (kbd "C-c C-t") #'org-agenda-todo-nextset))

(global-set-key (kbd "C-c a") 'org-agenda)

(use-package calfw
  :straight t
  :defer t
  :commands (calfw-open-calendar-buffer))

(use-package calfw-org
  :straight t
  :defer t
  :commands (calfw-org-open-calendar))

(setq org-agenda-block-separator ?─)
(setq line-spacing 0.15)

(provide 'my-productivity)
;;; my-productivity.el ends here -*- lexical-binding: t; -*-
