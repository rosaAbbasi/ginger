from parser.SMTNode import FPMul, FPNeg
from .rule_utils import is_not_nan, is_not_infinite, is_zero_all_asserts, is_negative


# a != (NaN , infinity), a<0 and  b = +-0.0 then a * b = -b
def match_isZero_mul_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPMul)):
        return False

    _, a, b = node.children

    b_is_zero = is_zero_all_asserts(b, all_asserts)

    if b_is_zero:
        a_is_not_nan = False
        a_is_not_infinite = False
        a_is_negative = False

        for assertion in all_asserts:
            assert_arg = assertion.children[0]

            if is_not_nan(a, assert_arg):
                a_is_not_nan = True
            if is_not_infinite(a, assert_arg):
                a_is_not_infinite = True
            if is_negative(a, assert_arg):
                a_is_negative = True

        return a_is_not_nan and a_is_not_infinite and a_is_negative
    else:
        return False


def apply_isZero_mul_2(node, all_asserts, type_):
    _, a, b = node.children
    return FPNeg(b), None
