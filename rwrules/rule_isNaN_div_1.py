from parser.SMTNode import FPDiv, FPIsNaN
from .rule_utils import is_not_nan, is_not_infinite, is_not_zero


# denominator != (zero, NaN , infinity) & (numerator / denominator) = NaN => nn = NaN
def match_isNaN_div_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPDiv)):
        return False

    _, numerator, denominator = node.children[0].children

    d_is_not_nan = False
    d_is_not_infinite = False
    d_is_not_zero = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(denominator, assert_arg):
            d_is_not_nan = True
        if is_not_infinite(denominator, assert_arg):
            d_is_not_infinite = True
        if is_not_zero(denominator, assert_arg):
            d_is_not_zero = True

    return d_is_not_nan and d_is_not_infinite and d_is_not_zero


def apply_isNaN_div_1(node, all_asserts, _):
    _, numerator, denominator = node.children[0].children
    return FPIsNaN(numerator), None
