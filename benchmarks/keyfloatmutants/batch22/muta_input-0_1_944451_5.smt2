; --- Preamble

(set-option :print-success false)

;;removed

(set-option :produce-models true)




(declare-const |ui_c_field_benchmarks.complex.Complex::$imaginaryPart| Float64)
(declare-const |ui_self_field_benchmarks.complex.Complex::$imaginaryPart| Float64)

(declare-const |ui_c_field_benchmarks.complex.Complex::$realPart| Float64)
(declare-const |ui_self_field_benchmarks.complex.Complex::$realPart| Float64)



(assert 
 (fp.isInfinite 
  (fp.add RNE 
   |ui_self_field_benchmarks.complex.Complex::$imaginaryPart|
   |ui_c_field_benchmarks.complex.Complex::$imaginaryPart|)))

(assert (not  
) (not 
  (fp.isNaN 
   (fp.add RNE 
    |ui_self_field_benchmarks.complex.Complex::$realPart|
    |ui_c_field_benchmarks.complex.Complex::$realPart|))))



(assert 
 (not 
  (fp.isNaN 
   |ui_self_field_benchmarks.complex.Complex::$imaginaryPart|)))

(assert (not  
) (not 
  (fp.isInfinite 
   |ui_self_field_benchmarks.complex.Complex::$imaginaryPart|)))

(assert 
 (not 
  (fp.isInfinite 
   |ui_self_field_benchmarks.complex.Complex::$realPart|)))

(assert 
 (not 
  (fp.isNaN 
   |ui_self_field_benchmarks.complex.Complex::$realPart|)))

(assert 
 (not 
  (fp.isNaN 
   |ui_c_field_benchmarks.complex.Complex::$realPart|)))

(assert 
 (not 
  (fp.isInfinite 
   |ui_c_field_benchmarks.complex.Complex::$realPart|)))

(assert 
 (not 
  (fp.isNaN 
   |ui_c_field_benchmarks.complex.Complex::$imaginaryPart|)))

(assert 
 (not 
  (fp.isInfinite 
   |ui_c_field_benchmarks.complex.Complex::$imaginaryPart|)))


(check-sat)