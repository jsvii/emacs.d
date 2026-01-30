;;; custom-coding-style.el --- gui configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(defun node-repl ()
  "start a node.js repl"
  (interactive)
  (setenv "NODE_NO_READLINE" "1") ;avoid fancy terminal codes
  (pop-to-buffer (make-comint "node-repl" "node" nil "--interactive")))


(when (maybe-require-package 'undo-tree)
  (global-undo-tree-mode))

(when (maybe-require-package 'editorconfig)
  (editorconfig-mode 1))

(use-package
  prettier-js
  :hook
  (js-mode
   js2-mode
   js-ts-mode
   typescript-mode
   typescript-ts-mode
   vue-mode)
  )

(provide 'custom-coding-style)
;;; custom-coding-style.el ends here
