;;; custom-init.el --- init custom configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(when (maybe-require-package 'undo-tree)
  (setq undo-tree-history-directory-alist '(("." . "~/.emacs/undo")))
  (global-undo-tree-mode)
  )

(require 'custom-h5)
(require 'custom-rime)
(require 'custom-font)
(require 'custom-org)
(require 'custom-ui)
(require 'custom-utils)
;; (require 'custom-lsp)
(require 'custom-coding-style)
(require 'custom-mise)

(provide 'custom-init)
;;; custom-init.el ends here
