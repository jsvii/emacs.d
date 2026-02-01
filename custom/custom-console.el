;;; custom-console.el --- gui configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
(use-package vterm
  :defer t
  :init
  (setq vterm-always-compile-module t)
  )

(require 'cl-lib)

(cl-defmacro defshell-command (func-name buffer-name command &optional (shell-type 'shell) (directory "~/"))
  "Define a function FUNC-NAME that runs COMMAND in SHELL-TYPE buffer named BUFFER-NAME.
SHELL-TYPE can be 'shell (default) or 'vterm.
DIRECTORY is optional starting directory (defaults to user home directory)."
  (let ((shell-create-code
         (cond
          ((eq shell-type 'shell)
           `(let ((default-directory ,directory))
              (let ((shell-buffer (shell ,buffer-name)))
                (with-current-buffer shell-buffer
                  (goto-char (point-max))
                  (insert ,command)
                  (comint-send-input))
                (pop-to-buffer shell-buffer))))
          ((eq shell-type 'vterm)
           `(let ((default-directory ,directory))
              (vterm ,buffer-name)
              (vterm-send-string (concat ,command "\n"))
              (pop-to-buffer ,buffer-name)))
          (t
           (error "Unknown shell-type: %s. Use 'shell or 'vterm" shell-type)))))
    `(defun ,func-name ()
       ,(format "Execute '%s' command in %s buffer %s (directory: %s)."
                command shell-type buffer-name directory)
       (interactive)
       (if (get-buffer ,buffer-name)
           (let ((window (get-buffer-window ,buffer-name)))
             (if window
                 (select-window window)
               (pop-to-buffer ,buffer-name)))
         ,shell-create-code))))

(defshell-command console-workspace "*console-workspace*" "pwd" shell "~/workspace")



(provide 'custom-console)
;;; custom-console.el ends here
