from parser.SMTNode import FPIsNaN, FPAdd
from .rule_utils import is_not_nan, is_not_infinite


# b != (NaN , infinity) & ( a + b ) = NaN => a = NaN
def match_isNaN_add_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsNaN) and isinstance(node.children[0], FPAdd)):
        return False

    sub_expr = node.children[0]
    _, a, b = sub_expr.children

    b_is_not_nan = False
    b_is_not_infinite = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(b, assert_arg):
            b_is_not_nan = True
        if is_not_infinite(b, assert_arg):
            b_is_not_infinite = True

    return b_is_not_nan and b_is_not_infinite


def apply_isNaN_add_1(node, all_asserts, _):
    sub_expr = node.children[0]
    _, a, b = sub_expr.children
    return FPIsNaN(a), None
