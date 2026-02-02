;;; custom-h5.el --- init custom configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(use-package
  typescript-mode
  :ensure t
  :config
  (setq typescript-indent-level 2)
  )


(use-package
  web-mode
  :ensure t
  :config
  (setq web-mode-indent-style 2)
  (setq web-mode-markup-indent-offset 2)
  (setq web-mode-css-indent-offset 2)
  (setq web-mode-code-indent-offset 2)
  (setq web-mode-block-padding 0)
  (setq web-mode-script-padding 0)
  (setq web-mode-style-padding 0)
  )

(define-derived-mode vue-mode web-mode
  "Vue"
  "A major mode derived from web-mode with custom settings."
  (setq-local web-mode-indent-style 2)
  (setq-local web-mode-markup-indent-offset 2)
  (setq-local web-mode-css-indent-offset 2)
  (setq-local web-mode-code-indent-offset 2)
  (setq-local web-mode-block-padding 0)
  (setq-local web-mode-script-padding 0)
  (setq-local web-mode-style-padding 0)
  )

(add-to-list 'auto-mode-alist '("\\.vue\\'" . vue-mode))


(add-to-list 'auto-mode-alist '("\\.zuo\\'" . scheme-mode))


;; lsp-proxy
(use-package
  yasnippet
  :load-path "/Users/lezhang1/.emacs.d/site-lisp"
  )
(use-package
  lsp-proxy
  :load-path "/Users/lezhang1/.emacs.d/site-lisp/lsp-proxy")



(use-package flymake-eslint
  :ensure t
  :config
  ;; If Emacs is compiled with JSON support
  (setq flymake-eslint-prefer-json-diagnostics t)
  )



(provide 'custom-h5)
;;; custom-h5.el ends here
