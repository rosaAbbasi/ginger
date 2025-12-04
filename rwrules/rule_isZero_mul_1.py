from parser.SMTNode import FPMul, FPNeg
from .rule_utils import is_not_nan, is_not_infinite, is_zero_all_asserts, is_negative


# b != (NaN , infinity), b < 0  and  a = +-0.0 then a * b = -a
def match_isZero_mul_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPMul)):
        return False

    _, a, b = node.children

    a_is_zero = is_zero_all_asserts(a, all_asserts)

    if a_is_zero:
        b_is_not_nan = False
        b_is_not_infinite = False
        b_is_negative = False

        for assertion in all_asserts:
            assert_arg = assertion.children[0]

            if is_not_nan(b, assert_arg):
                b_is_not_nan = True
            if is_not_infinite(b, assert_arg):
                b_is_not_infinite = True
            if is_negative(b, assert_arg):
                b_is_negative = True

        return b_is_not_nan and b_is_not_infinite and b_is_negative
    else:
        return False


def apply_isZero_mul_1(node, all_asserts, type_):
    _, a, b = node.children
    return FPNeg(a), None
