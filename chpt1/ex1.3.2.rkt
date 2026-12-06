#lang sicp

(define (square x) (* x x))

(define (smaller x y)
  (if (<= x y)
      x
      y))

(define (sum-squares-two-larger a b c)
  ;; This finds the sum of squares of the two larger numbers among the the three

  ;; Find the smallest number
  (define smallest (smaller (smaller a b) c))

  ;; Get the sum of squares of all the three numbers
  ;; Subtract the sum of squares of the smallest number
  (- (+ (square a) (square b) (square c)) (square smallest)))

(display "> 5 5 9")
(newline)
(sum-squares-two-larger 5 5 9)

; Tests: Ties
(newline)
(display "Testing Ties")
(newline)
(display "--------------------")
(newline)

(display "> 4 4 4")
(newline)
(sum-squares-two-larger 4 4 4)

(display "> 2 2 9")
(newline)
(sum-squares-two-larger 2 2 9)

(display "> 9 7 7")
(newline)
(sum-squares-two-larger 9 7 7)

(display "> 9 9 1")
(newline)
(sum-squares-two-larger 9 9 1)

; Tests: Zero
(newline)
(display "Testing Zeros")
(newline)
(display "--------------------")
(newline)

(display "> 0 0 0")
(newline)
(sum-squares-two-larger 0 0 0)

(display "> 0 3 4")
(newline)
(sum-squares-two-larger 0 3 4)

; Tests: Negatives
(newline)
(display "Testing Negatives")
(newline)
(display "--------------------")
(newline)

(display "> -5 1 2")
(newline)
(sum-squares-two-larger -5 1 2)

(display "> -3 -2 -1")
(newline)
(sum-squares-two-larger -3 -2 -1)

(display "> -4 -4 3")
(newline)
(sum-squares-two-larger -4 -4 3)

; Tests: Decimals
(newline)
(display "Testing Decimals")
(newline)
(display "--------------------")
(newline)

(display "> 0.1 0.2 0.3")
(newline)
(sum-squares-two-larger 0.1 0.2 0.3)

; Tests: Orderings of 1 2 3
; Every ordering should give 13 (4 + 9)

; Smallest number is in position a
(newline)
(display "Testing Orderings: smallest is a")
(newline)
(display "--------------------")
(newline)

(display "> 1 2 3")
(newline)
(sum-squares-two-larger 1 2 3)

(display "> 1 3 2")
(newline)
(sum-squares-two-larger 1 3 2)

; Smallest number is in position b
(newline)
(display "Testing Orderings: smallest is b")
(newline)
(display "--------------------")
(newline)

(display "> 2 1 3")
(newline)
(sum-squares-two-larger 2 1 3)

(display "> 3 1 2")
(newline)
(sum-squares-two-larger 3 1 2)

; Smallest number is in position c
(newline)
(display "Testing Orderings: smallest is c")
(newline)
(display "--------------------")
(newline)

(display "> 3 2 1")
(newline)
(sum-squares-two-larger 3 2 1)

(display "> 2 3 1")
(newline)
(sum-squares-two-larger 2 3 1)