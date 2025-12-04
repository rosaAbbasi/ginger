from parser.SMTNode import FPIsNaN, FPMul
from .rule_utils import is_not_nan, is_not_infinite, is_not_zero


# a != (NaN , infinity, zero) & ( a * b ) = NaN => b = NaN
def match_isNaN_mul_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPMul)):
        return False

    sub_expr = node.children[0]
    _, a, b = sub_expr.children

    a_is_not_nan = False
    a_is_not_infinite = False
    a_is_not_zero = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinite = True
        if is_not_zero(a, assert_arg):
            a_is_not_zero = True

    return a_is_not_nan and a_is_not_infinite and a_is_not_zero


def apply_isNaN_mul_2(node, all_asserts, _):
    sub_expr = node.children[0]
    _, a, b = sub_expr.children
    return FPIsNaN(b), None
