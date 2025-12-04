from parser.SMTNode import FPIsNaN, FPAdd
from .rule_utils import is_not_nan, is_not_infinite


# a != (NaN , infinity) & ( a + b ) = NaN => b = NaN
def match_isNaN_add_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPAdd)):
        return False

    sub_expr = node.children[0]
    _, a, b = sub_expr.children

    a_is_not_nan = False
    a_is_not_infinite = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinite = True

    return a_is_not_nan and a_is_not_infinite


def apply_isNaN_add_2(node, all_asserts, _):
    sub_expr = node.children[0]
    _, a, b = sub_expr.children
    return FPIsNaN(b), None
