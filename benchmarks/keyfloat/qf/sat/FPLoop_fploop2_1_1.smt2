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
    

(declare-fun ui_f_0 
 () U)

(declare-fun wellFormed 
 (U) Bool)

(declare-fun ui_anon_heap_LOOP 
 () U)

(declare-fun ui_xf 
 () U)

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

(declare-const sort_fpRoundingMode T)

(declare-const sort_Formula T)

(declare-const sort_numbers T)

(declare-const sort_benchmarks.fploop.FPLoop T)

(declare-const sort_Field T)

(declare-const sort_Heap T)

(assert 
 (distinct sort_any sort_fpRoundingMode sort_Formula sort_double sort_boolean sort_numbers sort_benchmarks.fploop.FPLoop sort_Field sort_Heap sort_Null))

; --- Axioms

(assert 
 (instanceof ui_f_0 sort_double))

(assert 
 (instanceof ui_anon_heap_LOOP sort_Heap))

(assert 
 (instanceof ui_xf sort_double))

(assert 
 (instanceof ui_self sort_benchmarks.fploop.FPLoop))

(assert 
 (instanceof ui_heap sort_Heap))

(assert 
 (instanceof |ui_java.lang.Object::<created>| sort_Field))

; --- Sequent

(assert 
 (fp.gt 
  (u2d ui_f_0) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (wellFormed ui_anon_heap_LOOP))

(assert 
 (fp.gt 
  (u2d ui_xf) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert ui_measuredByEmpty)

;;removedtrue)))

;;removedtrue)))

(assert 
 (wellFormed ui_heap))

(assert 
 (fp.lt 
  (u2d ui_f_0) 
  (fp #b0 #b10001100010 #b1001001111100101100100111001101000001000110011101010)))

(assert 
 (fp.gt 
  (fp.add RNE 
   (u2d ui_f_0) 
   (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.leq 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
  (fp.sub RNE 
   (fp #b0 #b10001100010 #b1001001111100101100100111001101000001000110011101010) 
   (fp.sub RNE 
    (fp.add RNE 
     (u2d ui_f_0) 
     (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
    (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.lt 
   (fp.sub RNE 
    (fp #b0 #b10001100010 #b1001001111100101100100111001101000001000110011101010) 
    (fp.sub RNE 
     (fp.add RNE 
      (u2d ui_f_0) 
      (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
     (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
   (fp.sub RNE 
    (fp #b0 #b10001100010 #b1001001111100101100100111001101000001000110011101010) 
    (fp.sub RNE 
     (u2d ui_f_0) 
     (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))))))

(assert 
 (not 
  (= ui_self null)))


(check-sat)