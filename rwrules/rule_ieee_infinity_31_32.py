from parser.SMTNode import FPAdd
from .rule_utils import is_neg_infinity, is_not_pos_infinity, is_not_nan, get_fp_constant_from_type


# w!=+∞ and w!=NaN then (−∞) + w=−∞ also w!=+∞ and w!=NaN then w+(−∞)=−∞, proof in IEEE infinity_31.smt2 and infinity_32.smt2
def match_ieee_infinity_31_32(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPAdd):
        return False

    _, a, b = node.children

    if not is_neg_infinity(a, all_asserts) and not is_neg_infinity(b, all_asserts):
        return False

    a_or_b_is_not_NaN = False

    if is_neg_infinity(a, all_asserts):

        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(b, assert_arg):
                a_or_b_is_not_NaN = True
        return a_or_b_is_not_NaN and is_not_pos_infinity(b, all_asserts)

    else:  # b is -oo
        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(a, assert_arg):
                a_or_b_is_not_NaN = True
        return a_or_b_is_not_NaN and is_not_pos_infinity(a, all_asserts)


def apply_ieee_infinity_31_32(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "-inf")
