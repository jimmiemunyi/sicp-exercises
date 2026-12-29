#lang sicp

(define (square x)
  (* x x))

(define (divides? a b)
  (= (remainder b a) 0))

(define (smallest-divisor n)
  (find-divisor n 2))

(define (find-divisor n test)
  (cond ((> (square test) n) n)
        ((divides? test n) test)
        (else (find-divisor n (+ test 1)))))


(display "smallest-divisor: 199")
(newline)
(smallest-divisor 199)

(display "smallest-divisor: 1999")
(newline)
(smallest-divisor 1999)

(display "smallest-divisor: 19999")
(newline)
(smallest-divisor 19999)
