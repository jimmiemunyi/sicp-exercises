#lang sicp

(define (cube-root x)
  (cube-root-iter 1.0 x))

(define (cube-root-iter guess x)
  (if (good-enough-improved guess x)
      guess
      (cube-root-iter (improve guess x) x)))

(define (improve guess x)
  (/ (+ (/ x (* guess guess)) (* 2 guess)) 3))

(define (good-enough-improved guess x)
  (< (abs (- guess (improve guess x))) (* guess 0.001)))

(display "∛27")
(newline)
(cube-root 27)

(display "∛27")
(newline)
(cube-root 0.000008)

(display "∛10^9")
(newline)
(cube-root 1000000000)