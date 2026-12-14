#lang sicp

(define (cube-root x)
  (cube-root-iter 0.0 1.0 x))

(define (cube-root-iter prev-guess guess x)
  (if (good-enough-improved prev-guess guess)
      guess
      (cube-root-iter guess (improve guess x) x)))

(define (improve guess x)
  (/ (+ (/ x (* guess guess)) (* 2 guess)) 3))

(define (good-enough-improved prev-guess guess)
  (< (abs (- guess prev-guess)) (* guess 0.001)))

(display "∛27")
(newline)
(cube-root 27)

(display "∛27")
(newline)
(cube-root 0.000008)

(display "∛10^9")
(newline)
(cube-root 1000000000)