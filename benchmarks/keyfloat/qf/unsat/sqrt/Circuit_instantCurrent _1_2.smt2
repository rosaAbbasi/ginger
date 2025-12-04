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
    

(declare-fun ui_time 
 () U)

(declare-fun keyselect 
 (U U U) U)

(declare-fun ui_heap 
 () U)

(declare-fun ui_self 
 () U)

(declare-fun fieldIdentifier 
 (U) Int)

(declare-const |field_benchmarks.complex.Circuit::$inductance| U)

(declare-const |field_benchmarks.complex.Circuit::$resistance| U)

(declare-const |field_benchmarks.complex.Circuit::$frequency| U)

(declare-const |field_benchmarks.complex.Circuit::$maxVoltage| U)

(declare-fun ui_measuredByEmpty 
 () Bool)

(declare-fun exactinstanceof 
 (U T) Bool)

(declare-fun |ui_java.lang.Object::<created>| 
 () U)

(declare-fun wellFormed 
 (U) Bool)

(declare-fun ui_c_5 
 () U)

(declare-fun ui_c_10 
 () U)

        
(declare-fun cosDouble 
 (Float64) Float64)
    

        
(declare-fun atanDouble 
 (Float64) Float64)
    

(declare-const sort_benchmarks.complex.Circuit T)

(declare-const sort_fpRoundingMode T)

(declare-const sort_Formula T)

(declare-const sort_numbers T)

(declare-const sort_Field T)

(declare-const sort_benchmarks.complex.Complex T)

(declare-const sort_Heap T)

(assert 
 (distinct sort_any sort_benchmarks.complex.Circuit sort_fpRoundingMode sort_Formula sort_double sort_boolean sort_numbers sort_Field sort_benchmarks.complex.Complex sort_Heap sort_Null))

; --- Axioms

(assert 
 (instanceof ui_time sort_double))

(assert 
 (instanceof ui_heap sort_Heap))

(assert 
 (instanceof ui_self sort_benchmarks.complex.Circuit))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.complex.Circuit::$inductance|) 
  (- 2)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.complex.Circuit::$resistance|) 
  (- 3)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.complex.Circuit::$frequency|) 
  (- 4)))

(assert 
 (= 
  (fieldIdentifier |field_benchmarks.complex.Circuit::$maxVoltage|) 
  (- 5)))

(assert 
 (instanceof |ui_java.lang.Object::<created>| sort_Field))

(assert 
 (instanceof ui_c_5 sort_benchmarks.complex.Complex))

(assert 
 (instanceof ui_c_10 sort_benchmarks.complex.Complex))

; --- Sequent

(assert 
 (fp.lt 
  (u2d ui_time) 
  (fp #b0 #b10000000111 #b0010110000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  (u2d ui_time) 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.lt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)) 
  (fp #b0 #b01111110111 #b0000011000100100110111010010111100011010100111111100)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)) 
  (fp #b0 #b01111110101 #b0000011000100100110111010010111100011010100111111100)))

(assert 
 (fp.lt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
  (fp #b0 #b10000000100 #b1001000000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.lt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double)) 
  (fp #b0 #b10000000101 #b1001000000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double)) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.lt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
  (fp #b0 #b10000000010 #b1000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  (u2d 
   (cast 
    (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert ui_measuredByEmpty)

;;removedtrue)))

;;removedtrue)))

(assert 
 (wellFormed ui_heap))

;;removedtrue)))

;;removedtrue)))

(assert 
 (fp.isInfinite 
  (fp.mul RNE 
   (fp.sqrt RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.div RNE 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
      (fp.div RNE 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))) 
     (fp.mul RNE 
      (fp.div RNE 
       (fp.sub RNE 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.div RNE 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
      (fp.div RNE 
       (fp.sub RNE 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.div RNE 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))))) 
   (cosDouble 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       (u2d 
        (cast 
         (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
      (u2d ui_time)) 
     (atanDouble 
      (fp.div RNE 
       (fp.div RNE 
        (fp.sub RNE 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.div RNE 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
       (fp.div RNE 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))))))))

(assert 
 (=> 
  (and 
   (not 
    (fp.isNaN 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
       (u2d ui_time)) 
      (atanDouble 
       (fp.div RNE 
        (fp.div RNE 
         (fp.sub RNE 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.div RNE 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))))))) 
   (not 
    (fp.isInfinite 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
       (u2d ui_time)) 
      (atanDouble 
       (fp.div RNE 
        (fp.div RNE 
         (fp.sub RNE 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.div RNE 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))))))) 
  (and 
   (fp.geq 
    (cosDouble 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
       (u2d ui_time)) 
      (atanDouble 
       (fp.div RNE 
        (fp.div RNE 
         (fp.sub RNE 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.div RNE 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.leq 
    (cosDouble 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
       (u2d ui_time)) 
      (atanDouble 
       (fp.div RNE 
        (fp.div RNE 
         (fp.sub RNE 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.div RNE 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))))) 
    (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (=> 
  (not 
   (fp.isNaN 
    (fp.div RNE 
     (fp.div RNE 
      (fp.sub RNE 
       (fp.mul RNE 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
       (fp.mul RNE 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
     (fp.div RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
       (fp.mul RNE 
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
      (fp.add RNE 
       (fp.mul RNE 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))))) 
  (and 
   (fp.geq 
    (atanDouble 
     (fp.div RNE 
      (fp.div RNE 
       (fp.sub RNE 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.div RNE 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
      (fp.div RNE 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))) 
    (fp #b1 #b01111111111 #b1001001000011111101101010100010001000010110100011000)) 
   (fp.leq 
    (atanDouble 
     (fp.div RNE 
      (fp.div RNE 
       (fp.sub RNE 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.div RNE 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
          (fp.add RNE 
           (fp.mul RNE 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
               (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
      (fp.div RNE 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
       (fp.add RNE 
        (fp.mul RNE 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
         (u2d 
          (cast 
           (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
        (fp.mul RNE 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
            (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))))) 
    (fp #b0 #b01111111111 #b1001001000011111101101010100010001000010110100011000)))))

(assert 
 (not 
  (fp.isNaN 
   (fp.mul RNE 
    (fp.sqrt RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.div RNE 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
       (fp.div RNE 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))) 
      (fp.mul RNE 
       (fp.div RNE 
        (fp.sub RNE 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.div RNE 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
       (fp.div RNE 
        (fp.sub RNE 
         (fp.mul RNE 
          (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.div RNE 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
           (fp.add RNE 
            (fp.mul RNE 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
        (fp.add RNE 
         (fp.mul RNE 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
          (u2d 
           (cast 
            (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
         (fp.mul RNE 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
             (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))))) 
    (cosDouble 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp.mul RNE 
         (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
         (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
        (u2d 
         (cast 
          (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
       (u2d ui_time)) 
      (atanDouble 
       (fp.div RNE 
        (fp.div RNE 
         (fp.sub RNE 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.div RNE 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
            (fp.add RNE 
             (fp.mul RNE 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
              (u2d 
               (cast 
                (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
             (fp.mul RNE 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
              (fp.mul RNE 
               (fp.mul RNE 
                (fp.mul RNE 
                 (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
                 (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
                (u2d 
                 (cast 
                  (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
               (u2d 
                (cast 
                 (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double)))))) 
        (fp.div RNE 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$maxVoltage|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))) 
         (fp.add RNE 
          (fp.mul RNE 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double)) 
           (u2d 
            (cast 
             (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$resistance|) sort_double))) 
          (fp.mul RNE 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))) 
           (fp.mul RNE 
            (fp.mul RNE 
             (fp.mul RNE 
              (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
              (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
             (u2d 
              (cast 
               (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$frequency|) sort_double))) 
            (u2d 
             (cast 
              (keyselect ui_heap ui_self |field_benchmarks.complex.Circuit::$inductance|) sort_double))))))))))))))

(assert 
 (not 
  (= ui_self null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_c_5 null)))

(assert 
 (not 
  (= ui_c_10 null)))

;;removedtrue))))

(assert 
 (not 
  (= ui_c_5 ui_c_10)))


(check-sat)