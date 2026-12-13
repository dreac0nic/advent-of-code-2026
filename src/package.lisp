;;;; package.lisp

(defpackage #:utility
  (:use #:cl #:arrows)
  (:export #:single?
           #:append1
           #:map-int
           #:filter
           #:most
           #:compose
           #:disjoin
           #:conjoin
           #:curry
           #:rcurry
           #:always
           #:clamp
           #:juxt))


(defpackage #:days.day-01
  (:use #:cl #:arrows #:cl-ppcre #:cl-advent-of-code #:utility))


(defpackage #:advent-of-code-2026
  (:use #:cl #:arrows))
