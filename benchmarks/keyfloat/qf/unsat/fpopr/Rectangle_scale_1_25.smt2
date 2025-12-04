; --- Preamble

(set-option :print-success false)

;;removed

(set-option :produce-models true)

(set-logic ALL)
    ; --- Declarations


(declare-sort T 0)

(declare-sort U 0)

(declare-const sort_any T)
    


(declare-fun u2b 
 (U) Bool)

;;removed

(declare-const sort_boolean T)

(declare-const TRUE U)

(declare-const FALSE U)
    


(declare-fun u2i 
 (U) Int)

(declare-fun i2u 
 (Int) U)

(declare-const sort_int T)
    

(declare-fun instanceof 
 (U T) Bool)


(declare-fun subtype 
 (T T) Bool)

(declare-fun typeof 
 (U) T)

(declare-fun cast 
 (U T) U)
    


(declare-const null U)

(declare-const sort_Null T)
    

        
(declare-fun u2f 
 (U) Float32)
        
(declare-fun f2u 
 (Float32) U)
        
(declare-const sort_float T)

        
(declare-fun u2d 
 (U) Float64)
        
(declare-fun d2u 
 (Float64) U)
        
(declare-const sort_double T)

        
(define-fun float_floor 
 (
  (x Float32)) Float32 
 (fp.roundToIntegral RTN x))
    

(declare-fun ui_arg2 
 () U)

(declare-fun ui_arg1 
 () U)

(declare-fun keyselect 
 (U U U) U)

(declare-fun ui_heap 
 () U)

(declare-fun ui_arg0 
 () U)

(declare-fun fieldIdentifier 
 (U) Int)

(declare-const |field_benchmarks.rectangle.Rectangle::$height| U)

(declare-const |field_benchmarks.rectangle.Rectangle::$width| U)

(declare-const |field_benchmarks.rectangle.Rectangle::$y| U)

(declare-const |field_benchmarks.rectangle.Rectangle::$x| U)

(declare-fun ui_measuredByEmpty 
 () Bool)

(declare-fun |ui_java.lang.Object::<created>| 
 () U)

(declare-fun wellFormed 
 (U) Bool)

(declare-fun ui_a_2 
 () U)

(declare-fun exactinstanceof 
 (U T) Bool)

(declare-fun ui_a_6 
 () U)

(declare-fun ui_r_6 
 () U)

(declare-fun ui_a_13 
 () U)

(declare-const sort_Formula T)

(declare-const sort_fpRoundingMode T)

(declare-const sort_benchmarks.rectangle.Rectangle T)

(declare-const sort_Heap T)

(declare-const sort_benchmarks.rectangle.AffineTransform T)

(declare-const sort_Field T)

(declare-const sort_benchmarks.rectangle.Area T)

(declare-const sort_numbers T)

(assert 
 (distinct sort_Formula sort_any sort_fpRoundingMode sort_double sort_Null sort_benchmarks.rectangle.Rectangle sort_boolean sort_Heap sort_benchmarks.rectangle.AffineTransform sort_Field sort_benchmarks.rectangle.Area sort_numbers))

; --- Axioms

(assert 
 (instanceof ui_arg2 sort_double))

(assert 
 (instanceof ui_arg1 sort_double))

(assert 
 (instanceof ui_heap sort_Heap))

(assert 
 (instanceof ui_arg0 sort_benchmarks.rectangle.Rectangle))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.rectangle.Rectangle::$height|) 
  (- 2)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.rectangle.Rectangle::$width|) 
  (- 3)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.rectangle.Rectangle::$y|) 
  (- 4)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.rectangle.Rectangle::$x|) 
  (- 5)))

(assert 
 (instanceof |ui_java.lang.Object::<created>| sort_Field))

(assert 
 (instanceof ui_a_2 sort_benchmarks.rectangle.Area))

(assert 
 (instanceof ui_a_6 sort_benchmarks.rectangle.AffineTransform))

(assert 
 (instanceof ui_r_6 sort_benchmarks.rectangle.Rectangle))

(assert 
 (instanceof ui_a_13 sort_benchmarks.rectangle.Area))

; --- Sequent

(assert 
 (fp.gt 
  (u2d ui_arg2) 
  (fp.neg 
   (fp #b0 #b10000000001 #b1001100110011001100110101101101110111000111110001110))))

(assert 
 (fp.leq 
  (u2d ui_arg2) 
  (fp #b0 #b10000000000 #b1000000000000011010001101101110001011101011000111001)))

(assert 
 (fp.gt 
  (u2d ui_arg1) 
  (fp #b0 #b10000000000 #b1000000000001001110101010110101111010111101111110111)))

(assert 
 (fp.leq 
  (u2d ui_arg1) 
  (fp #b0 #b10000000001 #b0000000000100111010100100101010001100000101010100110)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$height|) sort_double)) 
  (fp #b0 #b10000000000 #b1000000000000000000000001101011010111111100101001101)))

(assert 
 (fp.leq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$height|) sort_double)) 
  (fp #b0 #b10000000001 #b0000000000000110100011011011100010111010110001110001)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$width|) sort_double)) 
  (fp #b0 #b10000000000 #b1000110011001100110011001100110011001100110011001101)))

(assert 
 (fp.leq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$width|) sort_double)) 
  (fp #b0 #b10000000000 #b1101110111011001011111110110001010110110101011101000)))

(assert 
 (fp.geq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
  (fp.neg 
   (fp #b0 #b10000000001 #b0110000111101011100001010001111010111000010100011111))))

(assert 
 (fp.leq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
  (fp.neg 
   (fp #b0 #b10000000000 #b1011000010100011110101110000101000111101011100001010))))

(assert 
 (fp.geq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
  (fp.neg 
   (fp #b0 #b10000000001 #b0110000111101011100001010001111010111000010100011111))))

(assert 
 (fp.leq 
  (u2d 
   (cast 
    (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
  (fp.neg 
   (fp #b0 #b10000000000 #b1011000010100011110101110000101000111101011100001010))))

(assert ui_measuredByEmpty)

;;removedtrue)))

(assert 
 (wellFormed ui_heap))

;;removedtrue)))

;;removedtrue)))

(assert 
 (fp.leq 
  (fp.sub RNE 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (u2d ui_arg1)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.add RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$width|) sort_double))) 
      (u2d ui_arg1)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.leq 
  (fp.sub RNE 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (u2d ui_arg2))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      (fp.sub RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$height|) sort_double))) 
      (u2d ui_arg2))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

;;removedtrue)))

;;removedtrue)))

(assert 
 (fp.isInfinite 
  (fp.sub RNE 
   (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
   (fp.sub RNE 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
       (u2d ui_arg1)) 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
       (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
     (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.add RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$width|) sort_double))) 
       (u2d ui_arg1)) 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
       (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
     (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))))))

(assert 
 (not 
  (fp.isInfinite 
   (fp.sub RNE 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
    (fp.sub RNE 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
        (u2d ui_arg2))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (fp.sub RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$height|) sort_double))) 
        (u2d ui_arg2))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))))

(assert 
 (not 
  (fp.isNaN 
   (fp.sub RNE 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
    (fp.sub RNE 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (u2d ui_arg1)) 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (fp.add RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$width|) sort_double))) 
        (u2d ui_arg1)) 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))))

(assert 
 (not 
  (fp.isNaN 
   (fp.sub RNE 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
    (fp.sub RNE 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
        (u2d ui_arg2))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (fp.sub RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$height|) sort_double))) 
        (u2d ui_arg2))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))))

(assert 
 (not 
  (fp.isNaN 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (u2d ui_arg1)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isInfinite 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (u2d ui_arg1)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isInfinite 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (u2d ui_arg2))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isNaN 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$x|) sort_double)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_arg0 |field_benchmarks.rectangle.Rectangle::$y|) sort_double)) 
      (u2d ui_arg2))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (= ui_arg0 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_a_2 null)))

(assert 
 (not 
  (= ui_a_6 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_r_6 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_a_13 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_a_2 ui_a_13)))


(check-sat)