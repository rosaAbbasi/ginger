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
    

(declare-fun ui_length 
 (U) U)

(declare-fun ui_vec 
 () U)

(declare-const |KeY_all{i:int}(or(or(javaLtDouble(double::select(heap,vec,arr(i)),DFP(4(0(9(7(8(3(7(2(4(8(1(0(6(8(6(1(1(6(4(#))))))))))))))))))),0(#))),leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>| U)

        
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
    

(declare-fun keyselect 
(U U U) U)

(declare-fun ui_heap 
() U)

(declare-fun arr 
(U) U)

(declare-fun fieldIdentifier 
(U) Int)

(declare-const |KeY_all{i:int}(or(or(javaGtDouble(double::select(heap,vec,arr(i)),DFP(8(0(4(7(1(0(0(0(8(8(1(4(2(8(1(7(0(6(4(#))))))))))))))))))),0(#))),leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>| U)

(declare-const |KeY_all{i:int}(or(or(not(doubleIsInfinite(double::select(heap,vec,arr(i))))<<origin(requires @ Rotation.java @ line 30) ([])>>,leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>| U)

(declare-const |KeY_all{i:int}(or(or(not(doubleIsNaN(double::select(heap,vec,arr(i))))<<origin(requires @ Rotation.java @ line 30) ([])>>,leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>| U)

(declare-fun ui_measuredByEmpty 
() Bool)

(declare-fun |ui_java.lang.Object::<created>| 
() U)

(declare-fun wellFormed 
(U) Bool)

(declare-fun ui_x_arr_5 
() U)

(declare-fun exactinstanceof 
(U T) Bool)

(declare-fun ui_x_arr_11 
() U)

(declare-fun ui_x_arr_17 
() U)

(declare-fun ui_x_arr_23 
() U)

(declare-fun ui_x_arr_28 
() U)

(declare-const sort_Formula T)

(declare-const sort_fpRoundingMode T)

(declare-const sort_Heap T)

(declare-const sort_Field T)

(declare-const |sort_double[]| T)

(declare-const sort_numbers T)

(assert 
(distinct sort_Formula sort_any sort_fpRoundingMode sort_double sort_Null sort_int sort_boolean sort_Heap sort_Field |sort_double[]| sort_numbers))

; --- Axioms

(assert 
(instanceof ui_vec |sort_double[]|))

(assert 
(instanceof ui_heap sort_Heap))

(assert 
(instanceof |ui_java.lang.Object::<created>| sort_Field))

(assert 
(instanceof ui_x_arr_5 |sort_double[]|))

(assert 
(instanceof ui_x_arr_11 |sort_double[]|))

(assert 
(instanceof ui_x_arr_17 |sort_double[]|))

(assert 
(instanceof ui_x_arr_23 |sort_double[]|))

(assert 
(instanceof ui_x_arr_28 |sort_double[]|))

; --- Sequent

(assert 
(= 
(ui_length ui_vec) 
(i2u 2)))

(assert 
(u2b |KeY_all{i:int}(or(or(javaLtDouble(double::select(heap,vec,arr(i)),DFP(4(0(9(7(8(3(7(2(4(8(1(0(6(8(6(1(1(6(4(#))))))))))))))))))),0(#))),leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>|))

(assert 
(fp.lt 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
(fp.lt 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b10000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
(u2b |KeY_all{i:int}(or(or(javaGtDouble(double::select(heap,vec,arr(i)),DFP(8(0(4(7(1(0(0(0(8(8(1(4(2(8(1(7(0(6(4(#))))))))))))))))))),0(#))),leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>|))

(assert 
(fp.gt 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
(fp.gt 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)))

(assert 
(u2b |KeY_all{i:int}(or(or(not(doubleIsInfinite(double::select(heap,vec,arr(i))))<<origin(requires @ Rotation.java @ line 30) ([])>>,leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>|))

(assert 
(u2b |KeY_all{i:int}(or(or(not(doubleIsNaN(double::select(heap,vec,arr(i))))<<origin(requires @ Rotation.java @ line 30) ([])>>,leq(i,Z(neglit(1(#)))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>,geq(i,Z(2(#))))<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>)<<origin(requires @ Rotation.java @ line 30) ([requires @ Rotation.java @ line 30])>>|))

(assert ui_measuredByEmpty)

;;removedtrue)))

(assert 
(wellFormed ui_heap))

;;removedtrue)))

(assert 
(= 
(ui_length ui_x_arr_5) 
(i2u 2)))

;;removedtrue)))

(assert 
(= 
(ui_length ui_x_arr_11) 
(i2u 2)))

;;removedtrue)))

(assert 
(= 
(ui_length ui_x_arr_17) 
(i2u 2)))

;;removedtrue)))

(assert 
(= 
(ui_length ui_x_arr_23) 
(i2u 2)))

(assert 
(fp.leq 
(fp.sub RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double))) 
(fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

(assert 
(fp.leq 
(fp.sub RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double))) 
(fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)))

;;removedtrue)))

(assert 
(= 
(ui_length ui_x_arr_28) 
(i2u 2)))

(assert 
(fp.lt 
(fp.div RNE 
(fp.sub RNE 
(fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
(fp.sub RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double))) 
(fp #b0 #b01111001101 #b0010000000111010111110011110111001110101011000010110)))

(assert 
(not 
(fp.lt 
(fp.div RNE 
(fp.sub RNE 
(fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000) 
(fp.sub RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(fp.sub RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(fp.add RNE 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)) 
(fp.mul RNE 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111001001 #b0001101001100010011000110011000101000101110000000111))) 
(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)))) 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double))) 
(fp #b0 #b01111001101 #b0010000000111010111110011110111001110101011000010110))))

(assert 
(not 
(= ui_vec null)))

(assert 
(not 
(= ui_x_arr_5 null)))

;;removedtrue))))

(assert 
(not 
(= ui_x_arr_11 null)))

;;removedtrue))))

(assert 
(not 
(= ui_x_arr_5 ui_x_arr_11)))

(assert 
(not 
(= ui_x_arr_17 null)))

(assert 
(not 
(= ui_x_arr_17 ui_x_arr_11)))

;;removedtrue))))

(assert 
(not 
(= ui_x_arr_5 ui_x_arr_17)))

(assert 
(not 
(= ui_x_arr_23 null)))

(assert 
(not 
(= ui_x_arr_23 ui_x_arr_17)))

(assert 
(not 
(= ui_x_arr_23 ui_x_arr_11)))

;;removedtrue))))

(assert 
(not 
(= ui_x_arr_5 ui_x_arr_23)))

(assert 
(not 
(fp.isInfinite 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)))))

(assert 
(not 
(fp.isInfinite 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)))))

(assert 
(not 
(fp.isNaN 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 0))) sort_double)))))

(assert 
(not 
(fp.isNaN 
(u2d 
(cast 
(keyselect ui_heap ui_vec 
(arr 
(i2u 1))) sort_double)))))

(assert 
(not 
(= ui_x_arr_28 null)))

(assert 
(not 
(= ui_x_arr_28 ui_x_arr_23)))

(assert 
(not 
(= ui_x_arr_28 ui_x_arr_17)))

(assert 
(not 
(= ui_x_arr_28 ui_x_arr_11)))

;;removedtrue))))

(assert 
(not 
(= ui_x_arr_5 ui_x_arr_28)))

(assert 
(not 
(= ui_x_arr_5 ui_vec)))

(assert 
(not 
(= ui_x_arr_11 ui_vec)))

(assert 
(not 
(= ui_x_arr_17 ui_vec)))

(assert 
(not 
(= ui_x_arr_23 ui_vec)))


(check-sat)



