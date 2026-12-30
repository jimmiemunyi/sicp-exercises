#lang sicp
(#%require racket/trace)

(define (pascal row col)
  (cond ((< col 1) 0)
        ((> col row) 0)
        ((= row col) 1)
        ((= col 1) 1)
        (else (+
                (pascal (- row 1) (- col 1))
                (pascal (- row 1) col)))))

(trace pascal)
(pascal 5 3)