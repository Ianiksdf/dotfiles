;;; my-latex.el --- Setup for latex. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for the TeX system
;; _____________________________________________________________
;;
;;; Code:
;;
;; ▄████▄ ▄▄ ▄▄  ▄▄▄▄ ██████ ▄▄▄▄▄ ▄▄ ▄▄    ▄▄▄▄  ▄▄▄  ▄▄  ▄▄ ▄▄▄▄▄ ▄▄  ▄▄▄▄
;; ██▄▄██ ██ ██ ██▀▀▀   ██   ██▄▄  ▀█▄█▀   ██▀▀▀ ██▀██ ███▄██ ██▄▄  ██ ██ ▄▄
;; ██  ██ ▀███▀ ▀████   ██   ██▄▄▄ ██ ██   ▀████ ▀███▀ ██ ▀██ ██    ██ ▀███▀

(use-package auctex
  :ensure t
  :defer t
  :hook
  (LaTeX-mode . lsp-bridge-mode)
  (LaTeX-mode . LaTeX-math-mode)
  (LaTeX-mode . turn-on-reftex)
  :config
  (setq TeX-auto-save t)
  (setq TeX-parse-self t)
  (setq-default TeX-master nil)
  (setq lsp-bridge-enable-with-yasnippet t))

(setq LaTeX-section-hook
      '(LaTeX-section-heading
        LaTeX-section-title
        LaTeX-section-toc
        LaTeX-section-section
        LaTeX-section-label))


;; ____________________________________________________________
;;
;; REFTEX Settings
(use-package reftex
  :hook
  (LaTeX-mode . turn-on-reftex)
  :config
  (setq reftex-plug-into-AUCTeX t)
  (setq reftex-enable-partial-scans t)
  (setq reftex-save-parse-info t)
  (setq reftex-use-multiple-selection-buffers t)
  (setq reftex-toc-split-windows-horizontally t)
  (setq reftex-toc-split-windows-fraction 0.2))

;; _____________________________________________________________
;;
;; CDLATEX Settings
(use-package cdlatex
  :ensure t
  :hook
  (LaTeX-mode . turn-on-cdlatex)
  (org-mode . turn-on-org-cdlatex))

;; _____________________________________________________________

(add-hook 'LaTeX-mode-hook (lambda ()
                             (TeX-fold-mode 1)
                             (auto-fill-mode 1)

                             (flyspell-mode 1)
                             (setq flyspell-sort-corrections nil)
                             (setq flyspell-doublon-as-error-flag nil)

                             (setq split-width-threshold 80) ;  pdf-tool to open a pdf in the right side
                             (turn-on-auto-fill)             ; LaTeX mode，turn off auto fold
                             (latex-math-mode 1)
                             (outline-minor-mode 1)
                             (imenu-add-menubar-index)

                             (setq TeX-show-compilation nil) ; NOT display compilation windows
                             (setq TeX-global-PDF-mode t)    ; PDF mode enable, not plain
                             ;;(setq TeX-engine 'default)      ; use xelatex default
                             (setq TeX-clean-confirm nil)
                             (setq TeX-save-query nil)

                             (setq font-latex-fontify-script t)
                             ;; NOTE: this may conflict with lsp-bridge's own TAB binding
                             ;; for completion — test and remove if it fights lsp-bridge.
                             (define-key LaTeX-mode-map (kbd "TAB") 'TeX-complete-symbol)
                             ;;(setq TeX-electric-escape t)      ; press \ then, jump to mini-buffer to input commands
                             ;;(setq TeX-view-program-list '(("Evince" "evince %o"))) ;;
                             ;;(setq TeX-view-program-selection '((output-pdf "Evince")))
                             (setq TeX-view-program-selection '((output-pdf "PDF Tools"))
                                   TeX-view-program-list '(("PDF Tools" TeX-pdf-tools-sync-view))
                                   TeX-source-correlate-start-server t)
                             ;;(add-to-list 'TeX-command-list '("XeLaTeX" "%`xelatex%(mode)%' %t" TeX-run-TeX nil t))
                             ;;(setq TeX-command-default "XeLaTeX")
                             (add-to-list 'TeX-command-list '("LaTeX" "%`pdflatex -shell-escape --synctex=1%(mode)%' %t" TeX-run-TeX nil t))
                             (setq TeX-command-default "LaTeX")
                             ;;(setq TeX-command-default "pdflatex --synctex=1")

                             (setq TeX-fold-env-spec-list (quote (("[comment]" ("comment")) ("[figure]" ("figure")) ("[table]" ("table"))("[itemize]"("itemize"))("[enumerate]"("enumerate"))("[description]"("description"))("[overpic]"("overpic"))("[tabularx]"("tabularx"))("[code]"("code"))("[shell]"("shell")))))

                             (define-key LaTeX-mode-map (kbd "C-c C-p") 'reftex-parse-all)
                             (define-key LaTeX-mode-map (kbd "C-c C-g") #'pdf-sync-forward-search)

                             (setq LaTeX-section-hook
                                   '(LaTeX-section-heading
                                     LaTeX-section-title
                                     LaTeX-section-toc
                                     LaTeX-section-section
                                     LaTeX-section-label))

                             (setq pdf-sync-backward-display-action t
                                   pdf-sync-forward-display-action t
                                   TeX-source-correlate-mode t
                                   TeX-source-correlate-method '(
                                                                 (dvi . source-specials)
                                                                 (pdf . synctex))
                                   TeX-source-correlate-start-server t
                                   reftex-plug-into-AUCTeX t)
                             (add-hook 'TeX-after-compilation-finished-functions
                                       #'TeX-revert-document-buffer)
                             ))



(setq org-latex-packages-alist nil)

(dolist (pkg '("graphicx" "xcolor" "amsmath" "amssymb" "amsfonts" "tikz"
               "pgfplots" "pgfplotstable" "circuitikz" "chemfig"
               "mathtools" "bm" "siunitx" "float" "caption" "booktabs"))
  (add-to-list 'org-latex-packages-alist (list "" pkg t)))

(setq org-preview-latex-default-process 'dvisvgm)

(setq org-highlight-latex-and-related '(latex script entities))

(add-hook 'org-mode-hook
          (lambda ()
            (add-to-list 'completion-at-point-functions #'cape-tex)
            (add-to-list 'completion-at-point-functions #'yasnippet-capf)))

(add-hook 'tex-mode-hook #'lsp)
(add-hook 'latex-mode-hook #'lsp)
(add-hook 'LaTeX-mode-hook #'lsp)
(setq lsp-tex-server 'digestif)



(custom-set-faces
 '(org-latex-and-related
   ((t (:foreground "unspecified-fg" :weight normal :underline nil)))))


(defun my/text-scale-adjust-latex-previews ()
  "Adjust the size of latex preview fragments when changing the buffer's text scale."
  (pcase major-mode
    ('latex-mode
     (dolist (ov (overlays-in (point-min) (point-max)))
       (if (eq (overlay-get ov 'category)
               'preview-overlay)
           (my/text-scale--resize-fragment ov))))
    ('org-mode
     (dolist (ov (overlays-in (point-min) (point-max)))
       (if (eq (overlay-get ov 'org-overlay-type)
               'org-latex-overlay)
           (my/text-scale--resize-fragment ov))))))


(defun my/text-scale--resize-fragment (OV)
  "Latex image preview resize OV."
  (overlay-put
   OV 'display
   (cons 'image
         (plist-put
          (cdr (overlay-get OV 'display))
          :scale (+ 1.0 (* 0.25 text-scale-mode-amount))))))


(defun org-latex-global-preview ()
  "Render all LaTeX previews in the current buffer."
  (interactive)
  (org-latex-preview '(16)))

(add-hook 'text-scale-mode-hook #'my/text-scale-adjust-latex-previews)

(setq org-latex-compile-fast t)
(setq org-src-tab-acts-natively nil)

(provide 'my-latex)
;;; my-latex.el ends here -*- lexical-binding: t; -*-
