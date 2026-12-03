;; https://github.com/novoid/dot-emacs/blob/master/config.org#links-to-outlook-entities
(defun org-outlook-open (id)
  "Open the Outlook item identified by ID.  ID should be an Outlook GUID."
  ;; See my definition of this function above

  ;; You need to register outlook URL protocol handler in Windows, see
  ;; /mnt/c/Users/derek.graham/Documents/register_outlook_url_protocol.reg,
  ;; taken from
  ;; https://webcache.googleusercontent.com/search?q=cache:KFY1If26XpcJ:https://it.knightnet.org.uk/2014/06/outlook-2013-url-protocol-handler.html&cd=1&hl=en&ct=clnk&gl=uk&client=firefox-b-d]
  (w32-shell-execute "open" (concat "outlook:" id))
  ;; If this doesn't work then we'll need to call Outlook directly
  ;;(w32-shell-execute "open"
  ;;                   "C:\Program Files\Microsoft Office\root\Office16\OUTLOOK.EXE"
  ;;                   (concat "/select " "outlook:" id))
  )

;; See https://emacs.stackexchange.com/questions/12391/insert-org-id-link-at-point-via-outline-path-completion
;;
;; This allows you to get completion on linking to headings (e.g. TODOs) with
;; IDs
(defun org-id-complete-link (&optional arg)
  "Create an id: link using completion"
  (concat "id:"
          (org-id-get-with-outline-path-completion)))

;; Used in org-capture template
;; E.g. (dgraham/format-string-from-prompt "%G-W%V")
(defun dgraham/format-time-string-from-prompt (string)
  "Pass a string that format-string understands but based upon the
date the user provides."
  (format-time-string string (org-read-date nil 'totime nil "Review date: "))
  )

(defun dgraham/org-capture-target-for-weekly-review ()
  (let* (
         (review-date (org-read-date nil 'totime nil "Review date: "))
         ;; %G is the ISO week year as there can be some seemingly odd
         ;; situations where the ISO week number doesn't match the Gregorian
         ;; date.
         (review-date-string (format-time-string "/reviews/%G/%G-W%V-weekly_review.org" review-date))
         )
    ;; time-prompt isn't recognised and neither is C-1 to org-capture, looking
    ;; at the source code, it uses this, but doesn't work either. However, I use
    ;; it in the template file to get the review date not the current date.
    (setq org-overriding-default-time review-date)
    (concat org-roam-directory review-date-string)
    )
  )
