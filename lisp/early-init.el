;;; early-init.el --- Pre-GUI startup settings -*- lexical-binding: t -*-

;; Packages are initialized explicitly in init.el.
(setq package-enable-at-startup nil)

;; Fewer garbage collections during startup, then back to a sane value.
(setq gc-cons-threshold (* 64 1024 1024))
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 16 1024 1024))))

;; Fedora's site-start.d/cmake-init.el lacks a lexical-binding cookie, and
;; site-start loads between early-init.el and init.el.  Hide that `files'
;; warning during startup only, so later ones (e.g. our own files) still show.
(add-to-list 'warning-suppress-log-types '(files))
(add-hook 'after-init-hook
          (lambda ()
            (setq warning-suppress-log-types
                  (delete '(files) warning-suppress-log-types))))

;; Disable bars before the first frame is drawn (no flicker).
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(setq menu-bar-mode nil
      tool-bar-mode nil)
