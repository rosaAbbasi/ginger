; --- Preamble

(set-option :print-success false)

;;removed

(set-option :produce-models true)

(set-logic ALL)
    ; --- Declarations



(declare-fun ui_arg2 
 () Float64)

(declare-fun ui_arg1 
 () Float64)



(declare-const |field_benchmarks.rectangle.Rectangle::$height| Float64)

(declare-const |field_benchmarks.rectangle.Rectangle::$width| Float64)

(declare-const |field_benchmarks.rectangle.Rectangle::$y| Float64)

(declare-const |field_benchmarks.rectangle.Rectangle::$x| Float64)


; --- Axioms



; --- Sequent

(assert 
 (fp.gt 
  ui_arg2 
  (fp.neg 
   (fp #b0 #b10000000001 #b1001100110011001100110101101101110111000111110001110))))

(assert 
 (fp.leq 
  ui_arg2 
  (fp #b0 #b10000000000 #b1000000000000011010001101101110001011101011000111001)))

(assert 
 (fp.gt 
  ui_arg1 
  (fp #b0 #b10000000000 #b1000000000001001110101010110101111010111101111110111)))

(assert 
 (fp.leq 
  ui_arg1 
  (fp #b0 #b10000000001 #b0000000000100111010100100101010001100000101010100110)))

(assert (not  
) (fp.gt
|field_benchmarks.rectangle.Rectangle::$height|
  (fp #b0 #b10000000000 #b1000000000000000000000001101011010111111100101001101)))

(assert 
 (fp.leq
  |field_benchmarks.rectangle.Rectangle::$height|
  (fp #b0 #b10000000001 #b0000000000000110100011011011100010111010110001110001)))

(assert (not  
) (fp.gt 
  |field_benchmarks.rectangle.Rectangle::$width|
  (fp #b0 #b10000000000 #b1000110011001100110011001100110011001100110011001101)))

(assert 
 (fp.leq 
  |field_benchmarks.rectangle.Rectangle::$width|
  (fp #b0 #b10000000000 #b1101110111011001011111110110001010110110101011101000)))

(assert (not  
) (fp.geq 
  |field_benchmarks.rectangle.Rectangle::$y|
  (fp.neg 
   (fp #b0 #b10000000001 #b0110000111101011100001010001111010111000010100011111))))

(assert 
 (fp.leq 
  |field_benchmarks.rectangle.Rectangle::$y|
  (fp.neg 
   (fp #b0 #b10000000000 #b1011000010100011110101110000101000111101011100001010))))

(assert 
 (fp.geq 
  |field_benchmarks.rectangle.Rectangle::$x|
  (fp.neg 
   (fp #b0 #b10000000001 #b0110000111101011100001010001111010111000010100011111))))

(assert 
 (fp.leq 
  |field_benchmarks.rectangle.Rectangle::$x|
  (fp.neg 
   (fp #b0 #b10000000000 #b1011000010100011110101110000101000111101011100001010))))


(assert 
 (fp.leq 
  (fp.sub RNE 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      ui_arg1) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      (fp.add RNE 
       |field_benchmarks.rectangle.Rectangle::$x|
       |field_benchmarks.rectangle.Rectangle::$width|)
      ui_arg1) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
 (fp.leq 
  (fp.sub RNE 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      ui_arg2)) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      (fp.sub RNE 
       |field_benchmarks.rectangle.Rectangle::$y|
       |field_benchmarks.rectangle.Rectangle::$height|)
      ui_arg2)) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
  (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))


(assert 
 (fp.isInfinite 
  (fp.sub RNE 
   (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
   (fp.sub RNE 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       |field_benchmarks.rectangle.Rectangle::$x|
       ui_arg1) 
      (fp.mul RNE 
       |field_benchmarks.rectangle.Rectangle::$y|
       (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
     (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
    (fp.add RNE 
     (fp.add RNE 
      (fp.mul RNE 
       (fp.add RNE 
        |field_benchmarks.rectangle.Rectangle::$x|
        |field_benchmarks.rectangle.Rectangle::$width|)
       ui_arg1) 
      (fp.mul RNE 
       |field_benchmarks.rectangle.Rectangle::$y|
       (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
     (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))))))

(assert (not  
) (not 
  (fp.isInfinite 
   (fp.sub RNE 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
    (fp.sub RNE 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$x|
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$y|
        ui_arg2)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$x|
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (fp.sub RNE 
         |field_benchmarks.rectangle.Rectangle::$y|
         |field_benchmarks.rectangle.Rectangle::$height|)
        ui_arg2)) 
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
        |field_benchmarks.rectangle.Rectangle::$x|
        ui_arg1) 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$y|
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        (fp.add RNE 
         |field_benchmarks.rectangle.Rectangle::$x|
         |field_benchmarks.rectangle.Rectangle::$width|)
        ui_arg1) 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$y|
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
        |field_benchmarks.rectangle.Rectangle::$x|
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$y|
        ui_arg2)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.add RNE 
      (fp.add RNE 
       (fp.mul RNE 
        |field_benchmarks.rectangle.Rectangle::$x|
        (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
       (fp.mul RNE 
        (fp.sub RNE 
         |field_benchmarks.rectangle.Rectangle::$y|
         |field_benchmarks.rectangle.Rectangle::$height|)
        ui_arg2)) 
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))))

(assert 
 (not 
  (fp.isNaN 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      ui_arg1) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isInfinite 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      ui_arg1) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000))) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isInfinite 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      ui_arg2)) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))

(assert 
 (not 
  (fp.isNaN 
   (fp.add RNE 
    (fp.add RNE 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$x|
      (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)) 
     (fp.mul RNE 
      |field_benchmarks.rectangle.Rectangle::$y|
      ui_arg2)) 
    (fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))))


(check-sat)