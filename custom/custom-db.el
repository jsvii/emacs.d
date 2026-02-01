;;; custom-db.el --- gui configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; postgresql database
(use-package pg
  :ensure t
  :defer t)

(use-package pgmacs
  :ensure t
  :defer t
  :vc (:url "https://github.com/emarsden/pgmacs.git"
            :rev "v0.29")
  :after (pg)
  )

(provide 'custom-db)
;;; custom-db.el ends here
