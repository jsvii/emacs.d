;;; custom-ai-agent.el --- gui configurations -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(use-package agent-shell
  :ensure t
  :config
  (setq agent-shell-google-authentication
        (agent-shell-google-make-authentication :login t))

  (setq agent-shell-google-gemini-command
        '("gemini"
          "--allowed-tools" "run_shell_command" "list_directory"
          "read_many_files" "web_fetch" "google_web_search"))
  )


(setq agent-shell-google-gemini-command
      '("gemini"
        "--allowed-tools" "run_shell_command" "list_directory"
        "read_many_files" "web_fetch" "google_web_search"))


(use-package ai-code
  :ensure t
  :after (magit)
  :vc (:url "https://github.com/tninja/ai-code-interface.el"
            :rev "1.20")
  :config
  ;; use codex as backend, other options are 'claude-code, 'gemini, 'github-copilot-cli, 'opencode, 'grok, 'cursor, 'kiro, 'claude-code-ide, 'claude-code-el
  (ai-code-set-backend 'codex)
  ;; Enable global keybinding for the main menu
  (global-set-key (kbd "C-c a") #'ai-code-menu)
  ;; Optional: Use eat if you prefer, by default it is vterm
  ;; (setq ai-code-backends-infra-terminal-backend 'eat) ;; for openai codex, github copilot cli, opencode, grok, cursor-cli; for claude-code-ide.el, you can check their config
  ;; Optional: Turn on auto-revert buffer, so that the AI code change automatically appears in the buffer
  (global-auto-revert-mode 1)
  (ai-code-magit-setup-transients)
  (setq auto-revert-interval 1) ;; set to 1 second for faster update
  ;; Optional: Set up Magit integration for AI commands in Magit popups
  )



(provide 'custom-ai-agent)
;;; custom-ai-agent.el ends here
