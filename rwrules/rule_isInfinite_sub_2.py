from parser.SMTNode import FPIsInfinite, FPSub
from .rule_utils import is_negative, is_not_infinite


# x != infinity, x < 0, y < 0 , y - x = infinity => y = infinity
def match_isInfinite_sub_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsInfinite) and isinstance(node.children[0], FPSub)):
        return False

    sub_expr = node.children[0]
    _, a, b = sub_expr.children

    b_is_negative = False
    b_is_not_infinite = False
    a_is_negative = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_negative(b, assert_arg):
            b_is_negative = True
        if is_not_infinite(b, assert_arg):
            b_is_not_infinite = True
        if is_negative(a, assert_arg):
            a_is_negative = True

    return b_is_negative and b_is_not_infinite and a_is_negative


def apply_isInfinite_sub_2(node, all_asserts, _):
    sub_expr = node.children[0]
    _, a, b = sub_expr.children
    return FPIsInfinite(a), None
