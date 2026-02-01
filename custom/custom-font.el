;;; custom-font.el --- chinese environment -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
;; not WSL, ssh client, macos
;; WSL: WSL1 has "-Microsoft", WSL2 has "-microsoft-standard"

(defun custom-config-my-fonts (&optional frame)
  "My personal frame tweaks."
  (unless frame
    (setq frame (selected-frame)))
  (when frame
    (with-selected-frame frame
      (when (display-graphic-p)
        (let
            ((font-installed-p
              (lambda (font-name)
                (find-font (font-spec :name font-name))
                ))
             (default-font-list
              '("JetBrains Mono" "Source Code Pro" "Cascadia Code" "SF Mono"
                "Menlo" "Monaco" "Dejavu Sans Mono" "Fira Code"
                "Lucida Console" "Consolas" "SAS Monospace" "Iosevka Nerd Font Mono" ))
             (unicode-font-list
              '("Hack Nerd Font Mono" "Segoe UI Emoji"
                "Noto Sans Math" "Noto Sans Symbols2"))
             (han-font-list
              '("Sarasa Mono Slab SC" "思源黑体 CN" "思源宋体 CN"
                "Source Han Sans CN" "Source Han Serif CN"
                "WenQuanYi Micro Hei" "文泉驿等宽微米黑"
                "Microsoft Yahei UI" "Microsoft Yahei")
              )
             (symbol-font-list
              '("Noto Sans Symbols2")
              )
             (mathematical-font-list
              '("Noto Sans Math" "STIX Two Text")
              )
             (emoji-font-list
              '("Apple Color Emoji" "Segoe UI Emoji")
              )
             (font-size-normal
              (cond
               ((eq system-type 'gnu/linux) 20)
               ((eq system-type 'darwin) 20)
               )
              )
             )
          (progn
            (cl-loop for font in default-font-list
                     when (funcall font-installed-p font)
                     return (set-face-attribute
                             'default nil
                             :font (font-spec :family font
                                              :weight 'normal
                                              :slant 'normal
                                              :size font-size-normal)))
            (cl-loop for font-config in
                     `(
                       (,unicode-font-list . unicode)
                       (,han-font-list . han)
                       (,symbol-font-list . symbol)
                       (,mathematical-font-list . mathematical)
                       (,emoji-font-list . emoji)
                       )
                     do (cl-loop
                         for font in (car font-config)
                         when (funcall font-installed-p font)
                         return
                         (set-fontset-font
                          t
                          (cdr font-config)
                          (font-spec
                           :name font
                           :weight 'normal
                           :slant 'normal
                           :size font-size-normal
                           )
                          )
                         )
                     ))
          )
        ))))

(add-hook 'after-make-frame-functions #'custom-config-my-fonts t)
(custom-config-my-fonts)
(provide 'custom-font)
;;; custom-font.el ends here
