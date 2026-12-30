#lang sicp

(define (square x)
  (* x x))

(define (divides? a b)
  (= (remainder b a) 0))

(define (smallest-divisor n)
  (find-divisor n 2))

(define (next-test n)
  (if (= n 2)
      (+ n 1)
      (+ n 2)))

(define (find-divisor n test)
  (cond ((> (square test) n) n)
        ((divides? test n) test)
        (else (find-divisor n (next-test test)))))

(define (prime? n)
  (= (smallest-divisor n) n))

(define (timed-prime-test n)
  (start-prime-test n (runtime)))

(define (start-prime-test n start-time)
  (cond ((prime? n)
         (display n)
         (report-prime (- (runtime) start-time))
         #t)
        (else #f)))


(define (report-prime elapsed-time)
  (display "  ***  ")
  (display elapsed-time)
  (newline))


(define (search-for-primes start end needed)
  (define (iter n remaining)
    (cond ((and (<= n end) (> remaining 0))
           (if (timed-prime-test n)
               (iter (+ n 2) (- remaining 1))
               (iter (+ n 2) remaining)))))
  (iter (if (even? start)
            (+ start 1)
            start) needed))

(display "*********************************")
(newline)
(display "search for 3 primes: Band 10^16")
(newline)
(search-for-primes (expt 10 16) (expt 10 17) 3)
(newline)

(display "*********************************")
(newline)
(display "search for 3 primes: Band 10^17")
(newline)
(search-for-primes (expt 10 17) (expt 10 18) 3)
(newline)

(display "*********************************")
(newline)
(display "search for 3 primes: Band 10^18")
(newline)
(search-for-primes (expt 10 18) (expt 10 19) 3)
(newline)