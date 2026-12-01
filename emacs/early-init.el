;;; my-early-init.el --- Setup for emacs configurations -*- lexical-binding: t; -*-
;;
;; Copyleft (CL) I dont care )))
;;
;; Made by: Brinza Ionut Cristian
;; https://github.com/Ianiksdf/Emacs-Dotfiles
;;
;; ____________________________________________________________
;;
;;; Commentary:
;;  Early Init for Emacs config
;; _____________________________________________________________
;;
;;; Code:
;;
;; █████▄  ▄▄▄   ▄▄▄▄ ▄▄▄▄▄   ▄█████ ▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄▄▄▄▄ ▄▄ ▄▄  ▄▄  ▄▄▄▄  ▄▄▄▄
;; ██▄▄██ ██▀██ ███▄▄ ██▄▄    ▀▀▀▄▄▄ ██▄▄    ██     ██   ██ ███▄██ ██ ▄▄ ███▄▄
;; ██▄▄█▀ ██▀██ ▄▄██▀ ██▄▄▄   █████▀ ██▄▄▄   ██     ██   ██ ██ ▀██ ▀███▀ ▄▄██▀


(setq package-enable-at-startup nil)
(setq auto-save-list-file-prefix "~/.cache/emacs/auto-save-list/.saves-")
(startup-redirect-eln-cache "~/.cache/emacs/eln-cache/")
(setq auto-save-default t)

(setq read-process-output-max (* 8 1024 1024))
(setq auto-mode-case-fold nil)
(setq ad-redefinition-action 'accept)
(setq load-prefer-newer nil)

(setq frame-inhibit-implied-resize t)
(setq inhibit-startup-screen t)
(setq inhibit-startup-echo-area-message user-login-name)
(setq initial-major-mode 'fundamental-mode)
(setq initial-scratch-message nil)
(setq native-comp-speed 2)

(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)
(push '(horizontal-scroll-bars) default-frame-alist)

;;  ▄████   ▄▄▄  ▄▄▄▄  ▄▄▄▄   ▄▄▄   ▄▄▄▄ ▄▄▄▄▄   ▄█████  ▄▄▄  ▄▄    ▄▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄▄ ▄▄  ▄▄▄  ▄▄  ▄▄
;; ██  ▄▄▄ ██▀██ ██▄█▄ ██▄██ ██▀██ ██ ▄▄ ██▄▄    ██     ██▀██ ██    ██▄▄  ██▀▀▀   ██   ██ ██▀██ ███▄██
;;  ▀███▀  ██▀██ ██ ██ ██▄█▀ ██▀██ ▀███▀ ██▄▄▄   ▀█████ ▀███▀ ██▄▄▄ ██▄▄▄ ▀████   ██   ██ ▀███▀ ██ ▀██

(defvar my/file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil
      gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

(defvar my/gc-high-threshold (* 1024 1024 1024)
  "High GC threshold (1 GB) used during active editing.")

(defvar my/gc-low-threshold 800000
  "Low GC threshold (800 KB) restored during idle periods.")

(defun my/gc-set-high ()
  "Set `gc-cons-threshold' to `my/gc-high-threshold' before commands."
  (setq gc-cons-threshold my/gc-high-threshold))

(defun my/gc-idle-collect ()
  "Run `garbage-collect' and lower `gc-cons-threshold' when idle."
  (garbage-collect)
  (setq gc-cons-threshold my/gc-low-threshold))

;; Restore handlers, enable dynamic GC, and log startup time
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist my/file-name-handler-alist
                  gc-cons-percentage 0.2)
            (my/gc-set-high)
            (add-hook 'pre-command-hook #'my/gc-set-high)
            (run-with-idle-timer 15 t #'my/gc-idle-collect)
            (message "Emacs ready in %s with %d GCs."
                     (emacs-init-time) gcs-done)))

;;; early-init.el ends here
