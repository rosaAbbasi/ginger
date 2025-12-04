from parser.SMTNode import FPMul
from .rule_utils import is_pos_infinity, is_not_nan, is_positive, is_negative, is_positive_all_asserts, \
    is_negative_all_asserts, get_fp_constant_from_type


# also unsat for -zero
# 0<w and w!=NaN then w.+∞=+∞ from IEEE infinity_34.smt2
# w<0, w!=NaN then w.+∞=−∞ from  IEEE infinity_35.smt2
# 0<w, w!=NaN then +∞ .w=+∞ from IEEE infinity_37.smt2
# w<0, w!=NaN then +∞ .w =−∞ from  IEEE infinity_38.smt2
def match_ieee_infinity_34_35_37_38(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPMul):
        return False

    _, a, b = node.children

    if not is_pos_infinity(a, all_asserts) and not is_pos_infinity(b, all_asserts):
        return False

    a_or_b_is_not_NaN = False
    a_or_b_is_less_than_or_greater_than_zero = False

    if is_pos_infinity(a, all_asserts):
        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(b, assert_arg):
                a_or_b_is_not_NaN = True
            if is_negative(b, assert_arg) or is_positive(b, assert_arg):
                a_or_b_is_less_than_or_greater_than_zero = True
        return a_or_b_is_not_NaN and a_or_b_is_less_than_or_greater_than_zero

    else:  # b is +oo
        for assertion in all_asserts:
            assert_arg = assertion.children[0]
            if is_not_nan(a, assert_arg):
                a_or_b_is_not_NaN = True
            if is_negative(a, assert_arg) or is_positive(a, assert_arg):
                a_or_b_is_less_than_or_greater_than_zero = True

        return a_or_b_is_not_NaN and a_or_b_is_less_than_or_greater_than_zero


def apply_ieee_infinity_34_35_37_38(node, all_asserts, type_):
    _, a, b = node.children
    if is_pos_infinity(b, all_asserts):
        if is_negative_all_asserts(a, all_asserts):
            return get_fp_constant_from_type(node, type_, "-inf")

        if is_positive_all_asserts(a, all_asserts):
            return get_fp_constant_from_type(node, type_, "+inf")

    else:  # a is +oo
        if is_negative_all_asserts(b, all_asserts):
            return get_fp_constant_from_type(node, type_, "-inf")

        if is_positive_all_asserts(b, all_asserts):
            return get_fp_constant_from_type(node, type_, "+inf")
