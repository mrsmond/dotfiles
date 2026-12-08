;; Make sure that clicking on the X button of the window doesn't close
;; emacs without a prompt
(defadvice handle-delete-frame (around my-handle-delete-frame-advice activate)
  "Ask for confirmation before deleting the last frame"
  (let ((frame   (posn-window (event-start event)))
        (numfrs  (length (frame-list))))
    (when (or (> numfrs 1) (y-or-n-p "Really exit Emacs? "))
      ad-do-it)))

(defun dgraham/copy-file-name-to-clipboard ()
  "Copy the current buffer file name to the clipboard."
  (interactive)
  (let ((filename (if (equal major-mode 'dired-mode)
                      default-directory
                    (buffer-file-name))))
    (when filename
      (kill-new filename)
      (message "Copied buffer file name '%s' to the clipboard." filename))))


;; From https://emacsredux.com/blog/2013/06/21/eval-and-replace/
(defun eval-and-replace ()
  "Replace the preceding sexp with its value."
  (interactive)
  (backward-kill-sexp)
  (condition-case nil
      (prin1 (eval (read (current-kill 0)))
             (current-buffer))
    (error (message "Invalid expression")
           (insert (current-kill 0)))))

;; This function exists in the Windows version of Emacs, but since I'm running
;; this through WSL it's the Linux version of Emacs, which doesn't have this
;; command
;; https://github.com/microsoft/WSL/issues/3907
(when (and (eq 'system-type 'gnu/linux)
           (getenv "WSLENV"))

  (defun w32-shell-execute (operation document &optional parameters show-flag)
    (if (and operation (not (string= "open" operation)))
        (error "Don't know how to open %s" document)
      (call-process "/mnt/c/Windows/System32/cmd.exe" nil nil t "/c" "start" "\"\""
                    (concat ""
                            (replace-regexp-in-string "^/mnt/c/" "c:/" document)
                            "")
                    )
      )
    )
  )

(defun dgraham/insert-meeting-headline ()
  (interactive)
  (helm :sources
        ;; This is a macro to make building a source list for a file easier
        ;; (helm-source-in-file underneath)
        (helm-build-in-file-source
            ;; Name of source
            "Meetings"
            ;; The file where to get the strings, one per line
            (expand-file-name (f-join org-directory "ast/meeting_headlines.txt"))
          ;; What to do with the selected candidate(s)
          :action (helm-make-actions "Insert" (lambda (candidate) (insert candidate)))
          )
        )
  )

;; This is for yasnippet org-roam-daily-entry
(defun dgraham/select-meeting-headline ()
  (interactive)
  (helm :sources
        ;; This is a macro to make building a source list for a file easier
        ;; (helm-source-in-file underneath)
        (helm-build-in-file-source
            ;; Name of source
            "Meetings"
            ;; The file where to get the strings, one per line
            (expand-file-name (f-join org-directory "ast/meeting_headlines.txt"))
          ;; What to do with the selected candidate(s)
          :action (helm-make-actions "Select" (lambda (candidate) (concat "" candidate)))
          )
        )
  )

;; This is used in yasnippet to create a meeting headline in a journal entry
(defun dgraham/format-decoded-time (time)
  (let* (
         (hour (decoded-time-hour time))
         (min (decoded-time-minute time))
         )
    (format "%02d:%02d" hour min)
    )
  )

;; https://emacs.stackexchange.com/questions/63037/fast-way-to-copy-a-link-at-point-in-org-mode
;; This copies the org syntax for the link including the square brackets
(defun dgraham/yank-link ()
  (interactive)
  (let* ((context (org-element-context))
         (type (org-element-type context))
         (beg (org-element-property :begin context))
         (end (org-element-property :end context)))
    (when (eq type 'link)
      (copy-region-as-kill beg end))))

;; I created this to get the href
(defun dgraham/yank-link-href ()
  (interactive)
  (let* ((context (org-element-context))
         (type (org-element-type context))
         )
    (when (eq type 'link)
      (kill-new (org-element-property :raw-link context)))))

;; See https://emacs.stackexchange.com/questions/60690/change-font-size-globally-with-a-shortcut
;; focus-in-hook is obsolete, so I changed it
(defun dgraham/change-font-size (new-size)
  "Change the font size to the given value"
  (interactive "nNew font size: ")
  (set-face-attribute 'default nil :height (* 10 new-size))
  )

(defun dgraham/adjust-font-size-based-on-display ()
  (interactive)
  (let ((display-width (nth 3 (assq 'geometry (frame-monitor-attributes))))
        )
    (dgraham/change-font-size
     (cond ((<= display-width 1920) 12) ;; = Work laptop
           ((<= display-width 2560) 12) ;; UWHD
           ((<= display-width 4096) 10) ;; = my and work monitor
           )
     )
    )
  )

(require 'ansi-color)
(defun dgraham/display-ansi-colors ()
  (interactive)
  (ansi-color-apply-on-region (point-min) (point-max)))

;; It is the opposite of fill-paragraph
;; See https://emacs.stackexchange.com/a/2608
(defun unfill-paragraph ()
  "Takes a multi-line paragraph and makes it into a single line of text."
  (interactive)
  (let ((fill-column (point-max)))
    (fill-paragraph nil)))

;; See https://www.emacswiki.org/emacs/UnfillRegion
(defun unfill-region (beg end)
  "Unfill the region, joining text paragraphs into a single
    logical line.  This is useful, e.g., for use with
    `visual-line-mode'."
  (interactive "*r")
  (let ((fill-column (point-max)))
    (fill-region beg end)))
