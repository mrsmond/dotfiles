;;; packages.el --- dgraham-vulpea layer packages file for Spacemacs.  -*- lexical-binding: t; -*-
;;
;; Copyright (c) 2012-2025 Sylvain Benner & Contributors
;;
;; Author:  <derek.graham@LT3BMVGK3>
;; URL: https://github.com/syl20bnr/spacemacs
;;
;; This file is not part of GNU Emacs.
;;
;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.
;;
;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:

;; See the Spacemacs documentation and FAQs for instructions on how to implement
;; a new layer:
;;
;;   SPC h SPC layers RET
;;
;;
;; Briefly, each package to be installed or configured by this layer should be
;; added to `dgraham-vulpea-packages'. Then, for each package PACKAGE:
;;
;; - If PACKAGE is not referenced by any other Spacemacs layer, define a
;;   function `dgraham-vulpea/init-PACKAGE' to load and initialize the package.

;; - Otherwise, PACKAGE is already referenced by another Spacemacs layer, so
;;   define the functions `dgraham-vulpea/pre-init-PACKAGE' and/or
;;   `dgraham-vulpea/post-init-PACKAGE' to customize the package as it is loaded.

;;; Code:

(defconst dgraham-vulpea-packages
  '(vulpea
    vulpea-journal
    (vulpea-capf :location (recipe
                            :fetcher github
                            :repo "neonmei/vulpea-capf")))
  "The list of Lisp packages required by the dgraham-vulpea layer.

Each entry is either:

1. A symbol, which is interpreted as a package to be installed, or

2. A list of the form (PACKAGE KEYS...), where PACKAGE is the
    name of the package to be installed or loaded, and KEYS are
    any number of keyword-value-pairs.

    The following keys are accepted:

    - :excluded (t or nil): Prevent the package from being loaded
      if value is non-nil

    - :location: Specify a custom installation location.
      The following values are legal:

      - The symbol `elpa' (default) means PACKAGE will be
        installed using the Emacs package manager.

      - The symbol `local' directs Spacemacs to load the file at
        `./local/PACKAGE/PACKAGE.el'

      - A list beginning with the symbol `recipe' is a melpa
        recipe.  See: https://github.com/milkypostman/melpa#recipe-format")

(defun dgraham-vulpea/init-vulpea ()
  (use-package vulpea
    :init
    ;; In init, setq is needed
    (setq vulpea-db-sync-directories (list org-roam-directory))
    ;; org-roam compatibility
    (setq vulpea-db-exclude-property "ROAM_EXCLUDE")
    (setq vulpea-buffer-alias-property "ROAM_ALIASES")
    (setq vulpea-find-default-create-fn #'dgraham/vulpea-create-typed)
    (setq vulpea-insert-default-note-fn #'dgraham/vulpea-create-typed)
    :config
    (vulpea-db-autosync-mode +1)
    )
  )

(defun dgraham-vulpea/init-vulpea-journal ()
  (use-package vulpea-journal
    :after (vulpea vulpea-ui)
    :config
    (vulpea-journal-setup)
    :bind
    (
     ("<f5>" . vulpea-journal-previous)
     ("<f6>" . vulpea-journal-next)
     )
    )
  )

(defun dgraham-vulpea/init-vulpea-capf ()
  (require 'vulpea-capf)
  (add-hook 'org-mode-hook #'vulpea-capf-mode)
  )
