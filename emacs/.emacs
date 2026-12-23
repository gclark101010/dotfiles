;; -*- mode: elisp -*-
 
;; Disable the splash screen (to enable it agin, replace the t with 0)
;; Added by Package.el.  This must come before configurations of
;; installed packages.  Don't delete this line.  If you don't want it,
;; just comment it out by adding a semicolon to the start of the line.
;; You may delete these explanatory comments.

;; Stuff from Zamansky
(org-babel-load-file (expand-file-name "~/.dotfiles/emacs/myinit.org"))
;; End of Zamansky

;; Conditional load of local.el
;; For configs etc that you don't want in git
(let ((local-init (expand-file-name "local.el" user-emacs-directory)))
  (when (file-readable-p local-init)
    (load-file local-init)))

;; Enable transient mark mode
(transient-mark-mode 1)
 
;;;;Org mode configuration
;; Enable Org mode
(require 'org)
;; Make Org mode work with files ending in .org
;; (add-to-list 'auto-mode-alist '("\\.org$" . org-mode))
;; The above is the default in recent emacsen
 
 
;; org minor modes
(add-hook 'org-mode-hook 'org-indent-mode)
(add-hook 'org-mode-hook 'visual-line-mode)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-agenda-files '("~/Documents/org/EngLog.org"))
 '(org-directory "~/Documents/org")
 '(org-log-into-drawer t)
 '(org-startup-folded 'content)
 '(package-selected-packages
   '(counsel-projectile csv-mode elfeed-goodies elfeed-org elpy
			evil-surround exec-path-from-shell
			expand-region flycheck iedit jedi jinx
			json-mode lsp-metals lsp-ui magit markdown-toc
			org-cliplink pinentry poetry sbt-mode
			treemacs-evil treemacs-projectile undo-tree
			uuidgen valign yaml-mode zenburn-theme)))
 

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'dired-find-alternate-file 'disabled nil)
(put 'narrow-to-region 'disabled nil)
