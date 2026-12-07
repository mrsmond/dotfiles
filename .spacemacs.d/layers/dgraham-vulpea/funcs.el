;; From https://github.com/d12frosted/vulpea/blob/master/docs/user-guide.org#choosing-a-note-type and https://github.com/d12frosted/vulpea/discussions/599
(defvar dgraham/vulpea-note-types
  ;; Note this uses backtick instead of apostrophe because the file argument
  ;; used for org templates takes a string and I want to call functions
  `(
    ;;--------------------------------------------------------------------------------
    ;; Work
    ;;--------------------------------------------------------------------------------
    ("w" "Work")

    ("wa" "Area Of Responsibility"
     :title "%s AoR"
     :file-name "ast/${timestamp}-${slug}_aor.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head ("#+CATEGORY: work" "#+STARTUP: show2levels")
     :tags ("work" "ast" "aor")
     ;; Make sure this is only the body to avoid duplicate PROPERTIES
     :template ,(file-name-concat dgraham/org-template-directory "/ast/aor.org"))

    ("wi" "Interview"
     :title "Interview of %s"
     :file-name "ast/${timestamp}-interview_of_${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: interview"
     :tags ("work" "ast" "interview")
     ;; Make sure this is only the body to avoid duplicate PROPERTIES
     :template ,(file-name-concat dgraham/org-template-directory "/ast/interview.org"))

    ("wm" "Meeting"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: meeting"
     :tags ("work" "ast" "meeting")
     :body "\nA place to easily see all occurrences of this meeting as backlinks.\n")

    ("wn" "Note"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: work"
     :tags ("work" "ast" "note"))

    ("wp" "Person"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>")
                  ("ROAM_ALIASES" . "TODO")
                  ("DESCRIPTION" . "TODO")
                  )
     :head "#+CATEGORY: person"
     :tags ("work" "ast" "person")
     :body "Started on TODO\n\n* Questions\n")

    ("wj" "Project"
     :title "%s Project"
     :file-name "ast/${timestamp}-${slug}_project.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head ("#+CATEGORY: work" "#+STARTUP: show2levels")
     :tags ("work" "ast" "project")
     ;; Make sure this is only the body to avoid duplicate PROPERTIES
     :template ,(file-name-concat dgraham/org-template-directory "/ast/project.org"))

    ;;--------------------------------------------------------------------------------
    ;; Personal/non-work
    ;;--------------------------------------------------------------------------------
    ("p" "Personal")

    ("pn" "Personal note"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: personal"
     :tags ("personal" "note"))

    ("pj" "Project"
     :title "%s Project"
     :file-name "ast/${timestamp}-${slug}_project.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head ("#+CATEGORY: personal" "#+STARTUP: show2levels")
     :tags ("personal" "project")
     ;; Make sure this is only the body to avoid duplicate PROPERTIES
     :template ,(file-name-concat dgraham/org-template-directory "/personal/project.org"))
    )
  "This has the same definition as org-capture-templates as it gets passed to org-mks, which is what org-mode uses."
  )

(defun dgraham/vulpea-create-typed (title &optional _props)
  "Ask for a note type and create a note with TITLE."
  (let* ((spec (cddr (org-mks my-vulpea-note-types "Select a note type")))
         (template (plist-get spec :template)))
    (vulpea-create
     (format (or (plist-get spec :title) "%s") title)
     (plist-get spec :file-name)
     :tags (plist-get spec :tags)
     :head (plist-get spec :head)
     :body (if template
               (with-temp-buffer
                 (insert-file-contents
                  (expand-file-name template))
                 (buffer-string))
             (plist-get spec :body)))))
