from parser.SMTNode import FPSqrt, FPIsNaN
from .rule_utils import is_zero, is_positive


# x == 0 or x > 0 , isNaN (sqrt(x)) then isNaN(x)
def match_isNaN_sqrt_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPSqrt)):
        return False

    _, x = node.children[0].children

    x_is_zero = False
    x_is_pos = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_zero(x, assert_arg):
            x_is_zero = True
        if is_positive(x, assert_arg):
            x_is_pos = True

    return x_is_zero or x_is_pos


def apply_isNaN_sqrt_1(node, all_asserts, _):
    _, x = node.children[0].children
    return FPIsNaN(x), None
