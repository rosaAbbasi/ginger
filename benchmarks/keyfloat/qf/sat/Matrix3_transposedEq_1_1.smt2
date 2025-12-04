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
    

(declare-fun ui_measuredByEmpty 
 () Bool)

(declare-fun ui_self 
 () U)

(declare-fun exactinstanceof 
 (U T) Bool)

(declare-fun keyselect 
 (U U U) U)

(declare-fun ui_heap 
 () U)

(declare-fun |ui_java.lang.Object::<created>| 
 () U)

(declare-fun wellFormed 
 (U) Bool)

(declare-fun ui_m_5 
 () U)

        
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
    

(declare-fun fieldIdentifier 
 (U) Int)

(declare-const |field_benchmarks.matrix3.Matrix3::$a| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$e| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$i| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$d| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$h| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$c| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$g| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$b| U)

(declare-const |field_benchmarks.matrix3.Matrix3::$f| U)

(declare-const sort_fpRoundingMode T)

(declare-const sort_Formula T)

(declare-const sort_benchmarks.matrix3.Matrix3 T)

(declare-const sort_Field T)

(declare-const sort_Heap T)

(assert 
 (distinct sort_any sort_fpRoundingMode sort_Formula sort_double sort_boolean sort_benchmarks.matrix3.Matrix3 sort_Field sort_Heap sort_Null))

; --- Axioms

(assert 
 (instanceof ui_self sort_benchmarks.matrix3.Matrix3))

(assert 
 (instanceof ui_heap sort_Heap))

(assert 
 (instanceof |ui_java.lang.Object::<created>| sort_Field))

(assert 
 (instanceof ui_m_5 sort_benchmarks.matrix3.Matrix3))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$a|) 
  (- 2)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$e|) 
  (- 3)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$i|) 
  (- 4)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$d|) 
  (- 5)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$h|) 
  (- 6)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$c|) 
  (- 7)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$g|) 
  (- 8)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$b|) 
  (- 9)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.matrix3.Matrix3::$f|) 
  (- 10)))

; --- Sequent

(assert ui_measuredByEmpty)

;;removedtrue)))

;;removedtrue)))

(assert 
 (wellFormed ui_heap))

;;removedtrue)))

(assert 
 (fp.isNormal 
  (fp.sub RNE 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double)))) 
    (fp.mul RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double))) 
     (u2d 
      (cast 
       (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double)))) 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double)))) 
    (fp.mul RNE 
     (fp.mul RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double))) 
     (u2d 
      (cast 
       (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double)))))))

(assert 
 (not 
  (fp.eq 
   (fp.sub RNE 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double))) 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double)))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double)))) 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double))) 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double)))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double))))) 
   (fp.sub RNE 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double))) 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double)))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double)))) 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$c|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$e|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$g|) sort_double))) 
      (fp.mul RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$b|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$d|) sort_double))) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$i|) sort_double)))) 
     (fp.mul RNE 
      (fp.mul RNE 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$a|) sort_double)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$f|) sort_double))) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.matrix3.Matrix3::$h|) sort_double))))))))

(assert 
 (not 
  (= ui_self null)))

(assert 
 (not 
  (= ui_m_5 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_self ui_m_5)))


(check-sat)