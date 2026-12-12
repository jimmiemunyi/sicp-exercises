#lang sicp

(define (sqrt x)
  (sqrt-iter 1.0 0.0 x))

(define (sqrt-iter guess prev-guess x)
  (if (good-enough? guess prev-guess)
      guess
      (sqrt-iter (improve guess x) guess x)))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average a b)
  (/ (+ a b) 2.0))

(define (good-enough? guess prev-guess)
  (< (abs (- guess prev-guess)) (* guess 0.001)))


(display "√9")
(newline)
(sqrt 9)

(display "√0.0004")
(newline)
(sqrt 0.0004)

(display "√10^13")
(newline)
(sqrt 100000000000000)