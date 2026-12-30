#lang sicp

(define (negate x) (- 0 x))
(define (double x) (* x 2.0))
(define (halve x) (/ x 2.0))

(define (fast-mult a b)
  (cond ((= b 0) 0)
        ((< b 0) (negate (fast-mult a (negate b))))
        ((even? b) (fast-mult (double a) (halve b)))
        (else (+ a (fast-mult a (- b 1))))))

(display "5 fast-mult 4")
(newline)
(fast-mult 5 4)