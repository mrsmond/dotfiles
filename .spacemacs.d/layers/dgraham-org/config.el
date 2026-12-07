;; config.el is loaded before the packages defined in packages.el are loaded,
;; although packages.el is loaded before config.el

;; Org mode org files to scan
;;; This isn't recursive, but any more org files added to these
;;; directories will automatically be included in the agenda
;;; If you want both then do this:
;;;   (load-library "find-lisp")
;;;
;;;   (add-hook 'org-agenda-mode-hook (lambda ()
;;;   (setq org-agenda-files
;;;         (find-lisp-find-files "~/Dropbox/GTD/ActiveProjects" "\.org$"))
;;;   ))
(setq org-directory (expand-file-name (file-name-concat (getenv "USERPROFILE") "ownCloud/org")))

;; Even though I use vulpea, the notes are still under roam
(setq org-roam-directory (file-name-concat org-directory "roam"))

;; Version controlled in my dotfiles repo
(setq dgraham/org-template-directory (expand-file-name "~/.spacemacs.d/org/templates"))

(setq org-default-notes-file (file-name-concat org-directory "inbox.org"))

;; I use a hook to add files here that contain TODOs
(setq org-agenda-files (list (file-name-concat org-directory "ast")))
