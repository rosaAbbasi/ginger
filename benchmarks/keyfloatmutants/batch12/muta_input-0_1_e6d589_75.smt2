; --- Preamble

(set-option :print-success false)

;;removed

(set-option :produce-models true)

(set-logic ALL)
    ; --- Declarations



;(declare-fun ui_heap 
; () U)
;
;(declare-fun ui_self 
; () U)


(declare-const |field_benchmarks.complex.Circuit::$frequency| Float64)

(declare-const |field_benchmarks.complex.Circuit::$maxVoltage| Float64)


(declare-const ui_time Float64)

            
(declare-fun cosDouble 
 (Float64) Float64)
    


(assert (not  
) (fp.lt 
  ui_time 
  (fp #b0 #b10000000111 #b0010110000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  ui_time 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert (not  
) (fp.lt 
  |field_benchmarks.complex.Circuit::$frequency| 
  (fp #b0 #b10000000101 #b1001000000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  |field_benchmarks.complex.Circuit::$frequency| 
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.lt 
  |field_benchmarks.complex.Circuit::$maxVoltage|
  (fp #b0 #b10000000010 #b1000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.gt 
  |field_benchmarks.complex.Circuit::$maxVoltage|
  (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))



(assert 
 (fp.isInfinite 
  (fp.mul RNE 
   |field_benchmarks.complex.Circuit::$maxVoltage|
   (cosDouble 
    (fp.mul RNE 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
       (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
      |field_benchmarks.complex.Circuit::$frequency|)
     ui_time)))))

(assert 
 (=> 
  (and 
   (not 
    (fp.isNaN 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       |field_benchmarks.complex.Circuit::$frequency|)
      ui_time))) 
   (not 
    (fp.isInfinite 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       |field_benchmarks.complex.Circuit::$frequency|)
      ui_time)))) 
  (and 
   (fp.geq 
    (cosDouble 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       |field_benchmarks.complex.Circuit::$frequency|)
      ui_time)) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.leq 
    (cosDouble 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       |field_benchmarks.complex.Circuit::$frequency|)
      ui_time)) 
    (fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isNaN 
   (fp.mul RNE 
    |field_benchmarks.complex.Circuit::$maxVoltage|
    (cosDouble 
     (fp.mul RNE 
      (fp.mul RNE 
       (fp.mul RNE 
        (fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000) 
        (fp #b0 #b10000000000 #b1001001000011111101101010100010001000010110100011000)) 
       |field_benchmarks.complex.Circuit::$frequency|)
      ui_time))))))



(check-sat)