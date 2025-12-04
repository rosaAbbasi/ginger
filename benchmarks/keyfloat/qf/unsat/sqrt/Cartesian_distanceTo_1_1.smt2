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

(declare-fun keyselect 
 (U U U) U)

(declare-fun ui_heap 
 () U)

(declare-fun ui_that 
 () U)

(declare-fun |ui_java.lang.Object::<created>| 
 () U)

(declare-fun ui_self 
 () U)

(declare-fun exactinstanceof 
 (U T) Bool)

(declare-fun wellFormed 
 (U) Bool)

        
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

(declare-const |field_benchmarks.cartesianpolar.Cartesian::$x| U)

(declare-const |field_benchmarks.cartesianpolar.Cartesian::$y| U)

(declare-const sort_benchmarks.cartesianpolar.Cartesian T)

(declare-const sort_fpRoundingMode T)

(declare-const sort_Formula T)

(declare-const sort_Field T)

(declare-const sort_Heap T)

(assert 
 (distinct sort_any sort_benchmarks.cartesianpolar.Cartesian sort_fpRoundingMode sort_Formula sort_double sort_boolean sort_Field sort_Heap sort_Null))

; --- Axioms

(assert 
 (instanceof ui_heap sort_Heap))

(assert 
 (instanceof ui_that sort_benchmarks.cartesianpolar.Cartesian))

(assert 
 (instanceof |ui_java.lang.Object::<created>| sort_Field))

(assert 
 (instanceof ui_self sort_benchmarks.cartesianpolar.Cartesian))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.cartesianpolar.Cartesian::$x|) 
  (- 2)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.cartesianpolar.Cartesian::$y|) 
  (- 3)))

; --- Sequent

(assert ui_measuredByEmpty)

;;removedtrue)))

;;removedtrue)))

;;removedtrue)))

(assert 
 (wellFormed ui_heap))

(assert 
 (fp.isNaN 
  (fp.sqrt RNE 
   (fp.add RNE 
    (fp.mul RNE 
     (fp.sub RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double))) 
     (fp.sub RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)))) 
    (fp.mul RNE 
     (fp.sub RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double))) 
     (fp.sub RNE 
      (u2d 
       (cast 
        (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)) 
      (u2d 
       (cast 
        (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double))))))))

(assert 
 (not 
  (= ui_that null)))

(assert 
 (not 
  (= ui_self null)))

(assert 
 (not 
  (fp.isNaN 
   (u2d 
    (cast 
     (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)))))

(assert 
 (not 
  (fp.isInfinite 
   (u2d 
    (cast 
     (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)))))

(assert 
 (not 
  (fp.isNaN 
   (u2d 
    (cast 
     (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)))))

(assert 
 (not 
  (fp.isInfinite 
   (u2d 
    (cast 
     (keyselect ui_heap ui_that |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)))))

(assert 
 (not 
  (fp.isNaN 
   (u2d 
    (cast 
     (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)))))

(assert 
 (not 
  (fp.isInfinite 
   (u2d 
    (cast 
     (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$y|) sort_double)))))

(assert 
 (not 
  (fp.isNaN 
   (u2d 
    (cast 
     (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)))))

(assert 
 (not 
  (fp.isInfinite 
   (u2d 
    (cast 
     (keyselect ui_heap ui_self |field_benchmarks.cartesianpolar.Cartesian::$x|) sort_double)))))


(check-sat)