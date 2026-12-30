;;; packages.el --- dgraham-org layer packages file for Spacemacs.  -*- lexical-binding: t; -*-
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
;; added to `dgraham-org-packages'. Then, for each package PACKAGE:
;;
;; - If PACKAGE is not referenced by any other Spacemacs layer, define a
;;   function `dgraham-org/init-PACKAGE' to load and initialize the package.

;; - Otherwise, PACKAGE is already referenced by another Spacemacs layer, so
;;   define the functions `dgraham-org/pre-init-PACKAGE' and/or
;;   `dgraham-org/post-init-PACKAGE' to customize the package as it is loaded.


;; From

;;; Code:

(defconst dgraham-org-packages
  '(
    helm-org
    ;; helm-org-rifle initialised by org layer
    org
    ;; org-modern initialised by org layer through toggle org-enable-modern-support in dotspacemacs-configuration-layers
    org-noter
    org-ql
    org-super-agenda
    ;; org-transclusion initialised by org layer through toggle org-enable-transclusion-support t
    )
  "The list of Lisp packages required by the dgraham-org layer.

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


;; In alphabetical order as per dgraham-org-packages

(defun dgraham-org/post-init-helm-org ()
  ;; helm-org integration
  ;; org-set-tags changed to org-set-tags-command, see https://github.com/emacs-helm/helm-org/issues/3
  (with-eval-after-load 'helm-mode
    (add-to-list 'helm-completing-read-handlers-alist
                 '(org-capture . helm-org-completing-read-tags))
    (add-to-list 'helm-completing-read-handlers-alist
                 '(org-set-tags-command . helm-org-completing-read-tags)))
  )

;; config.el is called before the packages are initialised so use this way to
;; set things up that require packages to be already loaded
(defun dgraham-org/post-init-org ()
  ;;----------------------------------------------------------------------------
  ;; Variables
  ;;----------------------------------------------------------------------------

  ;; Define this here for consistency across files
  (setq org-todo-keywords
        '(
          ;; TODO Workflow
          (sequence
           ;; Open states
           ;; The first letter in brackets is the shortcut when changing state
           ;; ! means add a timestamp, but no note
           ;; @ mean add a note with timestamp
           "TODO(t!)"
           "NEXT(n!)"
           "STARTED(s!)"
           ;; Here the @ means a timestamped note on entry to the state, while
           ;; on exit from the state as given by /, just add a timestamp, no
           ;; note
           "WAITING(w@/!)"
           "|"
           ;; Done states
           "DONE(d!)"
           "CANCELLED(c@)"
           "DEFERRED(f@)"
           )
          ;; Question workflow
          (sequence "OPEN(!)" "|" "ANSWERED(!)")
          )
        )

  (setq org-agenda-skip-scheduled-if-done t
        org-agenda-skip-deadline-if-done t)

  ;; TODO Priorities are A, B, C, and D, with A highest
  (setq org-priority-highest ?A
        org-priority-default ?B
        org-priority-lowest  ?D)

  ;; Enable org-indent-mode by default, which indents text according to level
  ;; and hides stars
  ;; On a per-file basis this can be turned off with
  ;; #+STARTUP: noindent
  (setq org-startup-indented t)

  ;; By default, org-refile will only consider top-level targets, change
  ;; this to consider up to 5 levels down. Helm will display this as a
  ;; long list
  (setq org-refile-targets '((org-agenda-files :maxlevel . 5)))

  ;; This must be off to allow helm create its list correctly
  (setq org-outline-path-complete-in-steps nil)

  ;; Create new parents
  (setq org-refile-allow-creating-parent-nodes 'confirm)

  ;; Put file name first, which also allows you to refile to a top-level
  ;; heading
  (setq org-refile-use-outline-path 'file)

  ;; This is needed to stop occurrences of underscore being interpreted
  ;; as subscripts (same for ^ as super-script)
  (setq org-use-sub-superscripts '{})
  (setq org-export-with-sub-superscripts '{})

  (setq org-capture-templates
        ;; Note the backtick so I cat use functions in constructing the list
        `(
          ("t" "Todo [inbox]" entry
           ;; inbox gets used as a bucket so don't put it under Tasks like work.org
           (file ,(concat org-directory "/inbox.org"))
           "* TODO %?\n:LOGBOOK:\n- State \"TODO\"       from            %U\n:END:\nCreated from %a.")

          ("w" "Todo [work]" entry
           (file+headline ,(concat org-directory "/ast/work.org") "One-Off Tasks")
           "* TODO %?\n:LOGBOOK:\n- State \"TODO\"       from            %U\n:END:\nCreated from %a.")
          ("a" "Acronym" entry
           (file+headline ,(concat org-roam-directory "/ast/20220317161021-glossary.org") "Acronyms")
           "* %^{Acronym}\n:PROPERTIES:\n:ID: %(org-id-new)\n:DESCRIPTION: %^{Description}\n:END:\n%?")

          ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
          ("r" "Reviews")
          ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
          ;; Reviews are under a different category for two reasons:
          ;;   1. Although they are work based now, they should be for everything
          ;;   2. Leads to a nicer grouping of weekly, monthly, and yearly
          ("rw" "Weekly review" plain
                                        ; target
           ;; Make sure you manually create the folder with the year
           (file dgraham/org-capture-target-for-weekly-review)

                                        ; template
           (file ,(concat dgraham/org-template-directory "/reviews/weekly_review.org"))
           )
          ;;("rm" "Monthly review" plain
          ;; target
          ;; template
          ;;(file ,(concat dgraham/org-template-directory "/reviews/monthly_review.org"))
                                        ; )
          ;;("ry" "Yearly review" plain
          ;;(file ,(concat dgraham/org-template-directory "/reviews/yearly_review.org"))
          ;; )
          )
        )

  ;; When I add a TODO I want this recorded with a time stamp as then I know
  ;; when I created it
  (setq org-treat-insert-todo-heading-as-state-change t)

  ;; I have an org agenda layout with the TODOs as one buffer and the week
  ;; agenda as another, so I need to make them sticky to have both at once. I
  ;; have to refresh manually though
  ;;(customize-set-variable org-agenda-sticky t)

  ;; Put info on state changes of TODO keyword and CLOCK entries into the
  ;; LOGBOOK drawer.
  ;; No need to set org-clock-into-drawer as this sets it
  (setq org-log-into-drawer t)

  ;; Add notes when clocking out
  (setq org-log-note-clock-out t)

  ;; Before an image, add:
  ;; #+ATTR_ORG: :width 300px
  ;; or
  ;; #+ATTR_ORG: :width 50%
  ;;
  ;; To change the width of the image. If that property isn't given it will
  ;; display the image in it's original size
  (setq org-image-actual-width nil)

  ;; Makes some things look nicer
  (setq org-pretty-entities t
        ;; show actually italicized text instead of /italicized text/
        org-hide-emphasis-markers t
        org-fontify-whole-heading-line t
        org-fontify-done-headline t
        org-fontify-quote-and-verse-blocks t
        )

  ;; Hide tags from the agenda view that match these tags
  ;; If you want to OR strings instead of \\| you can use:
  ;;  (regexp-opt '("tag1" "tag2" "tag3"))
  ;;(setq org-agenda-hide-tags-regexp (regexp-opt '("project" "question" "has_todo")))
  ;; Or just remove them all
  (setq org-agenda-remove-tags t)

  ;; Widen the category in the agenda views
  (setq org-agenda-prefix-format
        '((agenda . " %i %-20:c%?-12t% s")
          (todo . " %i %-20:c")
          (tags . " %i %-20:c")
          (search . " %i %-20:c")))


  ;; When storing and inserting links, use the existing ID (set by
  ;; org-id-get-create) as the link instead of the text of the headline
  (setq org-id-link-to-org-use-id 'use-existing)

  ;; If on Windows
  ;; Commented out as I didn't get babel SQL to work with in-built sqlite
  ;;(setq org-babel-sqlite3-command emacsql-sqlite-executable)
  ;;(setq shell-command-switch "/c")

  (setq org-format-latex-options
        '(:foreground default :background default :scale 1.2 :html-foreground "Black" :html-background "Transparent" :html-scale 1.0 :matchers
                      ("begin" "$1" "$" "$$" "\\(" "\\[")))

  (setq org-transclusion-exclude-elements '(property-drawer keyword))

  (setq org-transclusion-extensions
        '(org-transclusion-src-lines org-transclusion-font-lock org-transclusion-indent-mode))

  ;; In combination with org-id-complete-link defined later, this allows
  ;; completion of headings with IDs when inserting a link
  (org-link-set-parameters "id"
                           :complete 'org-id-complete-link)

  (org-link-set-parameters "outlook"
                           :follow #'org-outlook-open)

  (org-babel-do-load-languages
   'org-babel-load-languages (quote ((emacs-lisp . t)
                                     (sqlite . t)
                                     (python . t))))

  ;;----------------------------------------------------------------------------
  ;; Faces
  ;;----------------------------------------------------------------------------
  ;; Make sure the checkbox blends in and doesn't have a weird box around it.
  ;; This assumes the zenburn theme.
  ;; org-checkbox face not loaded until org-faces is loaded
  (set-face-attribute 'org-checkbox
                      nil
                      :background "#3F3F3F"
                      :foreground "#CC9393"
                      :box nil
                      )

  ;; This requires the regex below to match the text to apply this face to
  (defface org-checkbox-done-text
    '((t (:foreground "#71696A")))
    "Face for the text part of a checked org-mode checkbox.")

  ;; From
  ;; https://jft.home.blog/2019/07/17/use-unicode-symbol-to-display-org-mode-checkboxes/
  ;; this is needed for the above face to work
  (font-lock-add-keywords
   'org-mode
   `(("^[ \t]*\\(?:[-+*]\\|[0-9]+[).]\\)[ \t]+\\(\\(?:\\[@\\(?:start:\\)?[0-9]+\\][ \t]*\\)?\\[\\(?:X\\|\\([0-9]+\\)/\\2\\)\\][^\n]*\n\\)"
      1 'org-checkbox-done-text prepend))
   'append)

  ;; From https://out-of-cheese-error.netlify.app/spacemacs-config
  ;;
  ;; Run command describe-char on the character to reveal the name, hex code
  ;; and font used to render (Hack doesn't render these symbols and used Deja Vu
  ;; Mono which looks horrible, so I installed Symbola).
  ;;
  ;; Use command insert-char then type the following names
  ;; ballot box (#x2610)= ☐
  ;; ballot box with check (#x2611) = ☑
  ;; shadowed white circle (#x274d) = ❍
  ;; #x means the number is in hex
  ;; the two numbers below are a range, see
  ;; http://www.fileformat.info/info/unicode/block/index.htm for ranges, this covers "Miscellaneous Symbols" and "Dingbats"
  (set-fontset-font t '(#x2600 . #x27bf) "Symbola")

  ;; Don't use bigger fonts for the headlines
  (setq zenburn-scale-org-headlines nil)

  ;; This is overridden by org-modern-todo-faces, but I'm keeping it in case
  ;; org-modern isn't enabled
  (setq org-todo-keyword-faces
        '(
          ;; zenburn-red+2
          ("STARTED" . (:foreground "#ECB3B3" :weight bold))
          ;; zenburn-yellow
          ("WAITING" . (:foreground "#F0DFAF" :weight bold))
          ))

  ;;----------------------------------------------------------------------------
  ;; Hooks/advice
  ;;----------------------------------------------------------------------------
  (add-hook 'org-mode-hook (lambda ()
                             "Beautify Org Checkbox Symbol"
                             (push '("[ ]" . "☐") prettify-symbols-alist)
                             (push '("[X]" . "☑" ) prettify-symbols-alist)
                             (push '("[-]" . "❍" ) prettify-symbols-alist)
                             (prettify-symbols-mode)))

  (add-hook 'org-mode-hook 'turn-on-auto-fill)

  ;; Add an ID to every TODO, I don't exclude it from org-roam because I want
  ;; the two-way linking
  (advice-add 'org-insert-todo-heading :after #'org-id-get-create)

  ;; Not sure what the advice way of doing this is
  (add-hook 'org-capture-mode-hook
            #'org-id-get-create)

  )

;; I don't use some of these packages very regularly so I can defer their
;; loading under one of it's commands is invoked
(defun dgraham-org/init-org-noter ()
  (use-package org-noter
    :defer t
    :commands (org-noter org-noter-insert-note)))

(defun dgraham-org/init-org-ql ()
  (use-package org-ql
    :defer t
    :commands (org-ql-search org-ql-view org-ql-find)))

(defun dgraham-org/init-org-super-agenda ()
  (use-package org-super-agenda
    :defer t
    )
  )

(defun dgraham-org/post-init-org-super-agenda ()

  ;; org-super-agenda layout - we need to set a custom agenda command because
  ;; org-super-agenda takes the items given to it by org-agenda-list or
  ;; org-todo-list etc. So to have both a week view with scheduled/deadline
  ;; tasks and then other todo items categorised, we need to run multiple agenda
  ;; commands
  (org-super-agenda-mode t)
  (setq org-agenda-custom-commands
        '(("u" "Super view"
           (
            (agenda "" (;; The default is week, but that has the problem that
                        ;; the same items appear in multiple days
                        (org-agenda-span 'day)
                        (org-super-agenda-groups
                         '(
                           (:discard
                            ;; Can't use variables or functions without some
                            ;; sort of escaping of data, which I don't know how
                            ;; to do
                            (:file-path "/home/dgraham/owncloud/org/[^/]*\.org$")
                            )
                           (:name "Today"
                                  :time-grid t
                                  :scheduled today
                                  :deadline today
                                  )
                           (:name "Overdue"
                                  :time-grid t
                                  :deadline past)
                           (:name "Re-schedule"
                                  :time-grid t
                                  :scheduled past)
                           (:name "Due Soon"
                                  :time-grid t
                                  :deadline future)
                           )))
                    ) ;; agenda
            (alltodo "" (
                         ;; Get rid of the default header "Global list of ..."
                         (org-agenda-overriding-header "")
                         (org-super-agenda-groups
                          '(
                            (:discard
                             ;; Can't use variables or functions without some
                             ;; sort of escaping of data, which I don't know how
                             ;; to do
                             (:file-path "/home/dgraham/owncloud/org/[^/]*\.org$")
                             )
                            (:name " Next "
                                   :and (
                                         :todo "NEXT"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Started "
                                   :and (
                                         :todo "STARTED"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Waiting "
                                   :and (
                                         :todo "WAITING"
                                         :not (:tag "someday")
                                         )
                                   )
                            (:name " Waiting (Someday)"
                                   :and (
                                         :todo "WAITING"
                                         :tag "someday"
                                         )
                                   )
                            ;; If you don't have this all other items will be
                            ;; put into a separate category
                            (:discard (:anything t))
                            )))
                     ) ;; alltodo
            ))) ;; org-agenda-custom-commands value
        )  ;; setq

  ;; Define a new super group category for org-super-agenda and org-ql
  (org-super-agenda--def-auto-group project "their project name"
    :key-form (org-super-agenda--when-with-marker-buffer (org-super-agenda--get-marker item)
                (if (string= (buffer-name) "work.org")
                    ;; old project or one-off tasks or someday in work.org
                    (when (org-up-heading-safe) (org-get-heading 'notags 'notodo))
                  ;; new project in an org-roam node
                  (car (cdr (car (org-collect-keywords '("TITLE")))))
                  )))
  )

(defun dgraham-org/post-init-org-modern ()

  ;; For some reason, I need to increase the height by 1.2, otherwise the text
  ;; for these keywords is smaller than the others. I'm inheriting from
  ;; org-modern-label which sets the height to 0.8 so is there some cumulative
  ;; effect?
  (setq org-modern-todo-faces
        '(
          ;; zenburn-red+2
          ("STARTED" :inherit (org-todo org-modern-label) :weight semibold :inverse-video t :foreground "#ECB3B3" :height 1.2)
          ;; zenburn-yellow
          ("WAITING" :inherit (org-todo org-modern-label) :weight semibold :inverse-video t :foreground "#F0DFAF" :height 1.2)
          )
        )
  )
