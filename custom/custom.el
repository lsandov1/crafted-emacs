;; enable different modes
(add-hook 'after-init-hook #'global-display-line-numbers-mode)
(add-hook 'after-init-hook #'global-auto-revert-mode)
(add-hook 'after-init-hook #'global-flycheck-mode)
(add-hook 'after-init-hook #'column-number-mode)
(add-hook 'after-init-hook #'helm-mode)
(add-hook 'after-init-hook #'xclip-mode)

;; place all backup files into backups folder
(setq backup-directory-alist `(("." . "~/.emacs.d/backups/")))

;; save #filename# auto-save files when emacs crashes into backups folder
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs.d/backups/" t)))

;; Enable epa-mode globally (usually on by default in modern Emacs)
(require 'epa-file)
(epa-file-enable)

;; ALWAYS use the mini-buffer/loopback for pinentry (avoids broken GUI popups)
(setq epa-pinentry-mode 'loopback)

;; Force Emacs to use symmetric encryption (passphrase only) by default, 
;; instead of forcing you to choose a public GPG key every time you save.
(setq epa-file-encrypt-to nil)

;; Add .asc to the regular expression of files handled by EasyPG
(setq epa-file-name-regexp "\\.\\(gpg\\|as[cx]\\)$")

;; Re-enable epa-file to apply the new regular expression
(epa-file-name-regexp-update)
