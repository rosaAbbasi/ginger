from parser.SMTNode import FPSqrt, FPIsNaN
from .rule_utils import is_not_nan, is_zero, is_positive, is_not_infinite


# x !=(NaN , inf) and (x==0 or x>0) then sqrt(x) != NAN
def match_isNaN_sqrt_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPSqrt)):
        return False

    _, x = node.children[0].children

    x_is_zero = False
    x_is_pos = False
    x_is_not_nan = False
    x_is_not_inf = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_zero(x, assert_arg):
            x_is_zero = True
        if is_positive(x, assert_arg):
            x_is_pos = True
        if is_not_nan(x, assert_arg):
            x_is_not_nan = True
        if is_not_infinite(x, assert_arg):
            x_is_not_inf = True

    return (x_is_zero or x_is_pos) and x_is_not_nan and x_is_not_inf


def apply_isNaN_sqrt_2(node, all_asserts, type_):
    _, x = node.children[0].children
    return "false", None
