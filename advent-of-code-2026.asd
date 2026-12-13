;;;; advent-of-code-2026.asd

(asdf:defsystem #:advent-of-code-2026
  :description "WE ADVENT OF CODE AGAIN BOYS 2026 HERE WE GO"
  :author "spenser <spenser.m.bray@gmail.com>"
  :license  "N/A"
  :version "0.0.1"
  :depends-on (#:uiop #:arrows #:cl-ppcre #:cl-advent-of-code)
  :serial t
  :components ((:module "src"
                :serial t
                :components
                ((:file "package")
                 (:file "utility")
                 (:module "days"
                  :serial t
                  :components
                  ((:file "day-01")))
                 (:file "advent-of-code-2026"))))
  :long-description
  #.(uiop:read-file-string
     (uiop:subpathname *load-pathname* "README.md")))
