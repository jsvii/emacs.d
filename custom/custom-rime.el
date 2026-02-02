;;; custom-rime.el --- chinese environment -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
;;
;; macos
;; brew install librime
;; http://github.com/rime/librime
;; for rime-share-data-dir
;; brew install --cask squirrel-app
;; rime-install wubi pinyin-simp
;; rime-install path
;; /Library/Input Methods/Squirrel.app/Contents/MacOS/rime-install
;; linux
;; pacman -S librime
;; apt install librime-dev
;; https://github.com/DogLooksGood/emacs-rime

(when (require-package 'rime)
  (if (eq system-type 'darwin)
      (setq rime-librime-root "/opt/homebrew/Cellar/librime/1.16.1_2"
            rime-emacs-module-header-root "/Applications/Emacs.app/Contents/Resources/include"
            ;; copy from /Library/Input Methods/Squirrel.app/Contents/SharedSupport
            rime-share-data-dir "~/.rime/ShareSupport"
            ))
  (setq rime-show-candidate 'popup)
  (setq default-input-method 'rime)
  )


(setq rime-share-data-dir "/Users/leo/.rime/ShareSupport")






(provide 'custom-rime)
;;; custom-rime.el ends here
