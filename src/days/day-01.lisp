;;;; days/day-01.lisp

(in-package #:days.day-01)

(defparameter *example* "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76")


(defun str->input (input)
  (->> input (split "\\n") (mapcar #'parse-integer)))


(defun count-ids (ids)
    (reduce (lambda (counts id)
              (acons id
                     (+ 1 (if (assoc id counts) (cdr (assoc id counts)) 0))
                     counts))
            ids
     :initial-value '()))


;;; Part 1
(defun part-one ()
  (with-puzzle
      (:year 2026 :day 1)
    (:input-binding puzzle-input)
    (submit-part-one (reduce #'*
                             (mapcar #'car
                                     (-> puzzle-input
                                         str->input
                                         count-ids
                                         (sort #'> :key #'cdr)
                                         (remove-duplicates :key #'car :from-end t)
                                         (subseq 0 3)))))))


;;; Part 2
(defun part-two ()
  (with-puzzle
      (:year 2026 :day 1)
    (:input-binding puzzle-input)
    (submit-part-two (reduce #'*
                             (mapcar #'car
                                     (-> puzzle-input
                                         str->input
                                         count-ids
                                         (sort #'> :key #'cdr)
                                         (remove-duplicates :key #'car :from-end t)
                                         (sort #'< :key #'cdr)
                                         (subseq 0 3)))))))
