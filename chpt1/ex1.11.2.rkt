#lang sicp
(#%require racket/trace)

(define (f n)
  (if (< n 3)
      n
      (f-iter 2 1 0 2 n)))

(define (f-iter a b c count n)
  (if (= count n)
      a
      (f-iter (+ a (* b 2) (* c 3))
              a
              b
              (+ count 1)
              n)))

(trace f)
(f 5)