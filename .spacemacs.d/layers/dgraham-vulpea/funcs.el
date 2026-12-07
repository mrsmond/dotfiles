;; From https://github.com/d12frosted/vulpea/blob/master/docs/user-guide.org#choosing-a-note-type and https://github.com/d12frosted/vulpea/discussions/599
(defvar dgraham/vulpea-note-types
  ;; Note I use a backtick so that I can create lambdas
  `(
    ;;--------------------------------------------------------------------------------
    ;; Work
    ;;--------------------------------------------------------------------------------
    ("w" "Work")

    ("wa" "Area Of Responsibility"
     :title "%s AoR"
     ;; Don't put _aor at the end as $slug includes the title, which already as AoR on it
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: work\n#+STARTUP: show2levels"
     :tags ("work" "ast" "aor")
     ;; Make sure that the template file contains only the body to avoid duplicate PROPERTIES
     ;; Note I use a lambda because dgraham/org-template-directory isn't defined when this file is loaded
     :template ,(lambda () (file-name-concat dgraham/org-template-directory "ast/aor.org")))

    ("wi" "Interview"
     :title "Interview of %s"
     ;; Don't put interview_of in the file name as $slug includes the title, which already has that in it
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: interview"
     :tags ("work" "ast" "interview")
     :template ,(lambda () (file-name-concat dgraham/org-template-directory "ast/interview.org")))

    ("wm" "Meeting"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: meeting"
     :tags ("work" "ast" "meeting")
     :body "A place to easily see all occurrences of this meeting as backlinks.\n")

    ("wn" "Note"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: work"
     :tags ("work" "ast" "note"))

    ("wp" "Person"
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>")
                  ("ROAM_ALIASES" . "<fill this in>")
                  ("DESCRIPTION" . "<fill this in>")
                  )
     :head "#+CATEGORY: person"
     :tags ("work" "ast" "person")
     :body "Started on <put date here>\n\n* Questions\n")

    ("wj" "Project"
     :title "%s Project"
     ;; Don't put _project in the file name as $slug includes the title, which already has that in it
     :file-name "ast/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: work\n#+STARTUP: show2levels"
     :tags ("work" "ast" "project")
     :template ,(lambda () (file-name-concat dgraham/org-template-directory "ast/project.org")))

    ;;--------------------------------------------------------------------------------
    ;; Personal/non-work
    ;;--------------------------------------------------------------------------------
    ("p" "Personal")

    ("pn" "Personal note"
     :file-name "personal/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: personal"
     :tags ("personal" "note"))

    ("pj" "Project"
     :title "%s Project"
     ;; Don't put _project in the file name as $slug includes the title, which already has that in it
     :file-name "personal/${timestamp}-${slug}.org"
     :properties (("CREATED" . "%<[%Y-%m-%d]>"))
     :head "#+CATEGORY: personal\n#+STARTUP: show2levels"
     :tags ("personal" "project")
     :template ,(lambda () (file-name-concat dgraham/org-template-directory "personal/project.org")))
    )
  "This has the same definition as org-capture-templates as it gets passed to org-mks, which is what org-mode uses."
  )

(defun dgraham/vulpea-create-typed (title &optional _props)
  "Ask for a note type and create a note with TITLE."
  (let* ((spec (cddr (org-mks dgraham/vulpea-note-types "Select a note type")))
         (template (plist-get spec :template))
         ;; Resolve :template to a file path:
         ;;   function -> call it to get the path
         ;;   string   -> use as-is
         ;;   nil      -> no template file
         (template-file (cond ((functionp template) (funcall template))
                              ((stringp template) template)
                              (t nil))))
    (vulpea-create
     (format (or (plist-get spec :title) "%s") title)
     (plist-get spec :file-name)
     :properties (plist-get spec :properties)
     :tags (plist-get spec :tags)
     :head (plist-get spec :head)
     :body (if template
               (with-temp-buffer
                 (insert-file-contents template-file)
                 (buffer-string))
             (plist-get spec :body)))))
