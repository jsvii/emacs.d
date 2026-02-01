;;; custom-keyboard.el --- gui configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(use-package kkp
  :ensure t
  :config
  ;; (setq kkp-alt-modifier 'alt) ;; use this if you want to map the Alt keyboard modifier to Alt in Emacs (and not to Meta)
  (setq kkp-super-modifier 'meta)
  (global-kkp-mode +1))

(use-package xclip
  :ensure t
  :config
  (unless (display-graphic-p) (xclip-mode 1))
  )


(provide 'custom-keyboard)
;;; custom-keyboard.el ends here
