from normalizationrules.rule_nan_equality import match_eq_NaN, apply_eq_NaN
from rewrite_rule import RewriteRule
from rwrules.rule_addSub_1 import match_addSub_1, apply_addSub_1
from rwrules.rule_addSub_2 import match_addSub_2, apply_addSub_2
from rwrules.rule_addSub_6 import match_addSub_6, apply_addSub_6
from rwrules.rule_isNaN_add_1 import match_isNaN_add_1, apply_isNaN_add_1
from rwrules.rule_isNaN_add_2 import match_isNaN_add_2, apply_isNaN_add_2
from rwrules.rule_isNaN_div_1 import match_isNaN_div_1, apply_isNaN_div_1
from rwrules.rule_isNaN_div_2 import match_isNaN_div_2, apply_isNaN_div_2
from rwrules.rule_isNaN_mul_1 import match_isNaN_mul_1, apply_isNaN_mul_1
from rwrules.rule_isNaN_mul_2 import match_isNaN_mul_2, apply_isNaN_mul_2
from rwrules.rule_isNaN_sub import match_isNaN_sub, apply_isNaN_sub
from rwrules.rule_mul_div_rem_1 import match_mul_div_rem_1, apply_mul_div_rem_1
from rwrules.rule_mul_div_rem_1_2 import match_mul_div_rem_1_2, apply_mul_div_rem_1_2
from rwrules.rule_mul_div_rem_2 import match_mul_div_rem_2, apply_mul_div_rem_2
from rwrules.rule_mul_div_rem_3 import match_mul_div_rem_3, apply_mul_div_rem_3
from rwrules.rule_simplify_1 import match_simplify_1, apply_simplify_1
from rwrules.rule_simplify_10 import match_simplify_10, apply_simplify_10
from rwrules.rule_simplify_14 import match_simplify_14, apply_simplify_14
from rwrules.rule_simplify_14_2 import match_simplify_14_2, apply_simplify_14_2
from rwrules.rule_simplify_18 import match_simplify_18, apply_simplify_18
from rwrules.rule_simplify_1_2 import match_simplify_1_2, apply_simplify_1_2
from rwrules.rule_simplify_7 import match_simplify_7, apply_simplify_7
from rwrules.rule_simplify_13 import match_simplify_13, apply_simplify_13
from rwrules.rule_simplify_4 import match_simplify_4, apply_simplify_4
from rwrules.rule_simplify_19 import match_simplify_19, apply_simplify_19
from rwrules.rule_ieee_NaN_2_3_5_6 import match_ieee_NaN_2_3_5_6, apply_ieee_NaN_2_3_5_6
from rwrules.rule_ieee_NaN_7 import match_ieee_NaN_7, apply_ieee_NaN_7
from rwrules.rule_ieee_NaN_8 import match_ieee_NaN_8, apply_ieee_NaN_8
from rwrules.rule_ieee_infinity_19_20 import match_ieee_infinity_19_20, apply_ieee_infinity_19_20
from rwrules.rule_ieee_infinity_21_22 import match_ieee_infinity_21_22, apply_ieee_infinity_21_22
from rwrules.rule_ieee_infinity_24_25 import match_ieee_infinity_24_25, apply_ieee_infinity_24_25
from rwrules.rule_ieee_infinity_26_27 import match_ieee_infinity_26_27, apply_ieee_infinity_26_27
from rwrules.rule_ieee_infinity_31_32 import match_ieee_infinity_31_32, apply_ieee_infinity_31_32
from rwrules.rule_ieee_infinity_34_35_37_38 import match_ieee_infinity_34_35_37_38, apply_ieee_infinity_34_35_37_38
from rwrules.rule_ieee_infinity_36_39_43_46 import match_ieee_infinity_36_39_43_46, apply_ieee_infinity_36_39_43_46
from rwrules.rule_ieee_infinity_41_42_44_45 import match_ieee_infinity_41_42_44_45, apply_ieee_infinity_41_42_44_45
from rwrules.rule_ieee_infinity_47 import match_ieee_infinity_47, apply_ieee_infinity_47
from rwrules.rule_isNaN_fma import match_isNaN_fma, apply_isNaN_fma
from rwrules.rule_true_false import match_true_false, apply_true_false
from rwrules.rule_isInfinite_div import match_isInfinite_div, apply_isInfinite_div
from rwrules.rule_isInfinite_add_1 import match_isInfinite_add_1, apply_isInfinite_add_1
from rwrules.rule_isInfinite_add_2 import match_isInfinite_add_2, apply_isInfinite_add_2
from rwrules.rule_isInfinite_sub_1 import match_isInfinite_sub_1, apply_isInfinite_sub_1
from rwrules.rule_isInfinite_sub_2 import match_isInfinite_sub_2, apply_isInfinite_sub_2
from rwrules.rule_isZero_mul_1 import match_isZero_mul_1, apply_isZero_mul_1
from rwrules.rule_isZero_mul_2 import match_isZero_mul_2, apply_isZero_mul_2
from rwrules.rule_isNaN_sqrt_2 import match_isNaN_sqrt_2, apply_isNaN_sqrt_2
from rwrules.rule_isNaN_sqrt_1 import match_isNaN_sqrt_1, apply_isNaN_sqrt_1


rewrite_rules = [
    RewriteRule("rule_addSub_1", match_addSub_1, apply_addSub_1),
    RewriteRule("rule_addSub_2", match_addSub_2, apply_addSub_2),
    RewriteRule("rule_isNaN_div_1", match_isNaN_div_1, apply_isNaN_div_1),
    RewriteRule("rule_isNaN_div_2", match_isNaN_div_2, apply_isNaN_div_2),
    RewriteRule("rule_isNaN_sub", match_isNaN_sub, apply_isNaN_sub),
    RewriteRule("rule_isNaN_add_1", match_isNaN_add_1, apply_isNaN_add_1),
    RewriteRule("rule_isNaN_add_2", match_isNaN_add_2, apply_isNaN_add_2),
    RewriteRule("rule_isNaN_mul_1", match_isNaN_mul_1, apply_isNaN_mul_1),
    RewriteRule("rule_isNaN_mul_2", match_isNaN_mul_2, apply_isNaN_mul_2),
    RewriteRule("rule_isNaN_mul_2", match_isNaN_mul_2, apply_isNaN_mul_2),
    RewriteRule("rule_addSub_6", match_addSub_6, apply_addSub_6),
    RewriteRule("rule_mul_div_rem_1", match_mul_div_rem_1, apply_mul_div_rem_1),
    RewriteRule("rule_mul_div_rem_1_2", match_mul_div_rem_1_2, apply_mul_div_rem_1_2),
    RewriteRule("rule_mul_div_rem_2", match_mul_div_rem_2, apply_mul_div_rem_2),
    RewriteRule("rule_mul_div_rem_3", match_mul_div_rem_3, apply_mul_div_rem_3),
    RewriteRule("rule_simplify_1", match_simplify_1, apply_simplify_1),
    RewriteRule("rule_simplify_1_2", match_simplify_1_2, apply_simplify_1_2),
    RewriteRule("rule_simplify_7", match_simplify_7, apply_simplify_7),
    RewriteRule("rule_simplify_10", match_simplify_10, apply_simplify_10),
    RewriteRule("rule_simplify_14", match_simplify_14, apply_simplify_14),
    RewriteRule("rule_simplify_14_2", match_simplify_14_2, apply_simplify_14_2),
    RewriteRule("rule_simplify_18", match_simplify_18, apply_simplify_18),
    RewriteRule("rule_simplify_13", match_simplify_13, apply_simplify_13),
    RewriteRule("rule_simplify_4", match_simplify_4, apply_simplify_4),
    RewriteRule("rule_simplify_19", match_simplify_19, apply_simplify_19),
    RewriteRule("rule_ieee_NaN_2_3_5_6", match_ieee_NaN_2_3_5_6, apply_ieee_NaN_2_3_5_6),
    RewriteRule("rule_ieee_NaN_7", match_ieee_NaN_7, apply_ieee_NaN_7),
    RewriteRule("rule_ieee_NaN_8", match_ieee_NaN_8, apply_ieee_NaN_8),
    RewriteRule("rule_ieee_infinity_19_20", match_ieee_infinity_19_20, apply_ieee_infinity_19_20),
    RewriteRule("rule_ieee_infinity_21_22", match_ieee_infinity_21_22, apply_ieee_infinity_21_22),
    RewriteRule("rule_ieee_infinity_24_25", match_ieee_infinity_24_25, apply_ieee_infinity_24_25),
    RewriteRule("rule_ieee_infinity_26_27", match_ieee_infinity_26_27, apply_ieee_infinity_26_27),
    RewriteRule("rule_ieee_infinity_31_32", match_ieee_infinity_31_32, apply_ieee_infinity_31_32),
    RewriteRule("rule_ieee_infinity_34_35_37_38", match_ieee_infinity_34_35_37_38, apply_ieee_infinity_34_35_37_38),
    RewriteRule("rule_ieee_infinity_36_39_43_46", match_ieee_infinity_36_39_43_46, apply_ieee_infinity_36_39_43_46),
    RewriteRule("rule_ieee_infinity_41_42_44_45", match_ieee_infinity_41_42_44_45, apply_ieee_infinity_41_42_44_45),
    RewriteRule("rule_ieee_infinity_47", match_ieee_infinity_47, apply_ieee_infinity_47),
    RewriteRule("rule_isNaN_fma", match_isNaN_fma, apply_isNaN_fma),
    RewriteRule("rule_true_false", match_true_false, apply_true_false),
    RewriteRule("rule_is_infinite_div", match_isInfinite_div, apply_isInfinite_div),
    RewriteRule("rule_isInfinite_add_1", match_isInfinite_add_1, apply_isInfinite_add_1),
    RewriteRule("rule_isInfinite_add_2", match_isInfinite_add_2, apply_isInfinite_add_2),
    RewriteRule("rule_isInfinite_sub_1", match_isInfinite_sub_1, apply_isInfinite_sub_1),
    RewriteRule("rule_isInfinite_sub_2", match_isInfinite_sub_2, apply_isInfinite_sub_2),
    RewriteRule("rule_isZero_mul_1", match_isZero_mul_1, apply_isZero_mul_1),
    RewriteRule("rule_isZero_mul_2", match_isZero_mul_2, apply_isZero_mul_2),
    RewriteRule("rule_isNaN_sqrt_2", match_isNaN_sqrt_2, apply_isNaN_sqrt_2),
    RewriteRule("rule_isNaN_sqrt_1", match_isNaN_sqrt_1, apply_isNaN_sqrt_1),

]

normalization_rules = [
    RewriteRule("rule_nan_equality", match_eq_NaN, apply_eq_NaN),
]
