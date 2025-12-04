from parser.SMTNode import FPDiv, FPIsNaN
from .rule_utils import is_not_nan, is_not_infinite, is_not_zero


#  numerator != (zero, NaN , infinity) & (numerator / denominator) = NaN => denominator = NaN
def match_isNaN_div_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPDiv)):
        return False

    _, numerator, denominator = node.children[0].children

    n_is_not_nan = False
    n_is_not_infinite = False
    n_is_not_zero = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(numerator, assert_arg):
            n_is_not_nan = True
        if is_not_infinite(numerator, assert_arg):
            n_is_not_infinite = True
        if is_not_zero(numerator, assert_arg):
            n_is_not_zero = True

    return n_is_not_nan and n_is_not_infinite and n_is_not_zero


def apply_isNaN_div_2(node, all_asserts, _):
    _, _, denominator = node.children[0].children
    return FPIsNaN(denominator), None
