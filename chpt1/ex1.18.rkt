#lang sicp

(define (negate x) (- 0 x))
(define (double x) (* x 2.0))
(define (halve x) (/ x 2.0))

(define (fast-mult a b)
  (fast-mult-iter a b 0))

(define (fast-mult-iter a counter s)
  (cond ((= counter 0) s)
        ((< counter 0) (negate (fast-mult-iter a (negate counter) s)))
        ((even? counter) (fast-mult-iter (double a)
                                         (halve counter)
                                         s))
        (else (fast-mult-iter a
                              (- counter 1)
                              (+ a s)))))

(display "5 fast-mult 4")
(newline)
(fast-mult 5 4)