;; By default, org-store-link is SPC a o l and org-insert-link is , i l. Make
;; these both available under the major mode leader key (,)
(spacemacs/set-leader-keys-for-major-mode 'org-mode "<" 'org-store-link)
(spacemacs/set-leader-keys-for-major-mode 'org-mode ">" 'org-insert-link)

;; Put helm-org-refile commands under , l (org-roam uses r)
;;
;; The m seems to be needed for the word rifle to be used as the name of the
;; key prefix, otherwise it just says prefix. See ~/.emacs.d/layers/+emacs/org/packages.el
(spacemacs/declare-prefix-for-mode 'org-mode "ml" "rifle")
(spacemacs/set-leader-keys-for-major-mode 'org-mode "ll" 'helm-org-rifle)
(spacemacs/set-leader-keys-for-major-mode 'org-mode "lk" 'helm-org-rifle-current-buffer)

(spacemacs/set-leader-keys-for-major-mode 'org-mode "/" 'dgraham/yank-link)
(spacemacs/set-leader-keys-for-major-mode 'org-mode "@" 'dgraham/yank-link-href)
