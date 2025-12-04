from parser.SMTNode import FPAdd
from .rule_utils import is_pos_infinity, is_not_nan, is_not_neg_infinity, get_fp_constant_from_type


#  ;w!=−∞, ;w!=NaN -> (+∞) + w=+∞ and  w+(+∞)=+∞ from IEEE infinity_26.smt2 and infinity_27.smt2
def match_ieee_infinity_26_27(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPAdd):
        return False

    _, a, b = node.children

    if not is_pos_infinity(a, all_asserts) and not is_pos_infinity(b, all_asserts):
        return False

    a_or_b_is_not_NaN = False

    if is_pos_infinity(a, all_asserts):

        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(b, assert_arg):
                a_or_b_is_not_NaN = True
        return a_or_b_is_not_NaN and is_not_neg_infinity(b, all_asserts)

    else:  # b is +oo
        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(a, assert_arg):
                a_or_b_is_not_NaN = True
        return a_or_b_is_not_NaN and is_not_neg_infinity(a, all_asserts)


def apply_ieee_infinity_26_27(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "+inf")
