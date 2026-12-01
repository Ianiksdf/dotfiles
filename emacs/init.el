;;; my-init.el --- Setup for emacs configurations. -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Configurations for Dashboard and other cosmetics
;; _____________________________________________________________
;;
;;; Code:
;;
;;  ▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄   ▄▄▄  ▄▄  ▄▄▄▄ ▄▄ ▄▄ ▄▄▄▄▄▄
;; ███▄▄   ██   ██▄█▄ ██▀██ ██ ██ ▄▄ ██▄██   ██
;; ▄▄██▀   ██   ██ ██ ██▀██ ██ ▀███▀ ██ ██   ██


(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(declare-function straight-use-package "straight")
(straight-use-package 'use-package)

(use-package straight
  :custom
  (straight-built-in-pseudo-packages '(emacs nadvice python image-mode project flymake))
  (straight-use-package-by-default t))

(use-package use-package
  :custom
  (use-package-always-ensure t))

;; ▄████▄  ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄
;; ██▄▄██ ███▄▄ ███▄▄ ██▄▄  ███▄▄   ██  ███▄▄
;; ██  ██ ▄▄██▀ ▄▄██▀ ██▄▄▄ ▄▄██▀   ██  ▄▄██▀

(dolist (cale '("~/.config/emacs/lisp/"
				"~/.config/emacs/lisp/coding/"))
  (add-to-list 'load-path cale))

(dolist (pkg-emacs '(my-core
					 my-funcs
					 my-navigator
					 my-productivity
					 my-latex
					 my-scaffolding
					 my-magivel
					 my-ui))
  (require pkg-emacs))

(dolist (pkg-code '(my-web
					my-kotlin))
  (require pkg-code))

;; ▄▄▄▄▄ ▄▄   ▄▄  ▄▄▄   ▄▄▄▄  ▄▄▄▄    ▄▄▄  ▄▄ ▄▄ ▄▄▄▄▄▄ ▄▄▄   ▄▄▄▄ ▄▄▄▄▄ ▄▄  ▄▄ ▄▄▄▄▄ ▄▄▄▄   ▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄▄
;; ██▄▄  ██▀▄▀██ ██▀██ ██▀▀▀ ███▄▄   ██▀██ ██ ██   ██  ██▀██ ██ ▄▄ ██▄▄  ███▄██ ██▄▄  ██▄█▄ ██▀██  ██   ██▄▄
;; ██▄▄▄ ██   ██ ██▀██ ▀████ ▄▄██▀   ██▀██ ▀███▀   ██  ▀███▀ ▀███▀ ██▄▄▄ ██ ▀██ ██▄▄▄ ██ ██ ██▀██  ██   ██▄▄▄

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-latex-and-related ((t (:foreground "unspecified-fg" :weight normal :underline nil)))))
(put 'narrow-to-page 'disabled nil)

(provide 'init)
;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("456697e914823ee45365b843c89fbc79191fdbaff471b29aad9dcbe0ee1d5641"
	 "93011fe35859772a6766df8a4be817add8bfe105246173206478a0706f88b33d"
	 "576ed62a547dc6a1268735de27a32c44b15d9f2d729e491a3fc9a401037da180"
	 "4990532659bb6a285fee01ede3dfa1b1bdf302c5c3c8de9fad9b6bc63a9252f7"
	 default)))
