;;; custom-rime.el --- chinese environment -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
;;
;; macos
;; brew install librime
;; http://github.com/rime/librime
;; for rime-share-data-dir
;; brew install --cask squirrel-app


;; https://github.com/DogLooksGood/emacs-rime

(when (require-package 'rime)
  (if (eq system-type 'darwin)
      (setq rime-librime-root "/opt/homebrew/Cellar/librime/1.16.1_2"
            rime-emacs-module-header-root "/Applications/Emacs.app/Contents/Resources/include"
            ))
  (setq rime-show-candidate 'popup)
  (setq default-input-method 'rime)
  )

(setq rime-librime-root "/opt/homebrew/Cellar/librime/1.16.1_2"
      rime-emacs-module-header-root "/Applications/Emacs.app/Contents/Resources/include"
      rime-share-data-dir "~/.rime/SharedSupport"
      )

;; q d imya

(provide 'custom-rime)
;;; custom-rime.el ends here
