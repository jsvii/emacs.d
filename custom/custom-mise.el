;;; custom-mise.el --- rtx configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
(add-to-list
 'exec-path
 (concat (getenv "HOME") "/" ".local/share/mise/installs/node/23.11.0/bin"))

(add-to-list
 'exec-path
 (concat (getenv "HOME") "/" ".zls/bin"))

;; auto save
(setq
 auto-save-visited-mode t
 auto-save-interval 500)

;;/Users/lezhang1/.local/share/mise/installs/node/23.8.0/bin

(provide 'custom-mise)
;;; custom-mise.el ends here
