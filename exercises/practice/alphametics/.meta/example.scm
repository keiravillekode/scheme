(import (rnrs))

class DIGIT < $IS_LT{DIGIT} is
   attr letter : CHAR;
   attr rank : INT; -- lowest column where letter appears
   attr weight : FLIST{INT};
   attr leading : INT; -- 1 if digit cannot be 0
   attr number : INT;

(define-record-type digit
  (fields name (mutable coach) stats))

(define (split-words puzzle)
  (let loop ((acc '())
             (end (string-length puzzle))
             (current (- (string-length puzzle) 1)))
    (cond
      ((< current 0) (cons (substring puzzle (+ current 1) end) acc))
      ((char=? (string-ref puzzle current) #\space) (loop (cons (substring puzzle (+ current 1) end) acc) current (- current 1)))
      (else (loop acc end (- current 1))))))

(define (solve puzzle)
  'implement-me!)
