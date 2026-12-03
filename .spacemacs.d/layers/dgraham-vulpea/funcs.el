;;TODO: Do I need this?
(defun dgraham/vulpea-target-for-work-person ()
  '(:file-name "ast/${timestamp}_${slug}.org")
  )

;;TODO: Do I need this?
(defun dgraham/vulpea-template-for-work-person ()
  '(
    :tags ("person")
    :head "#+category: person"
    :properties (("CREATED" . "%<[%Y-%m-%d]>"))
    :body "\n * Questions\n"
    )
  )
