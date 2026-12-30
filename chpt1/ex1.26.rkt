#lang sicp

(define (square x) (* x x))

(define max-rand 4294967087)

(define (random-big limit)
  (if (<= limit max-rand)
      (random limit)
      (let* ((q (quotient (+ limit max-rand -1) max-rand))
             (candidate (+ (* (random-big q) max-rand)
                           (random max-rand))))
        (if (< candidate limit)
            candidate
            (random-big limit)))))

(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (* (expmod base (/ exp 2) m)
                       (expmod base (/ exp 2) m)) m))
        (else (remainder (* base (expmod base (- exp 1) m)) m))))

(define (fermat-test n)
  (define (try-it a)
    (= (expmod a n n) a))
  (try-it (+ 1 (random-big (- n 1)))))

(define (fast-prime? n times)
  (cond ((= times 0) true)
        ((fermat-test n) (fast-prime? n (- times 1)))
        (else #f)))

(define (timed-prime-test n)
  (start-prime-test n (runtime)))

(define (start-prime-test n start-time)
  (cond ((fast-prime? n 10)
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