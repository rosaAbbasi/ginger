from parser.SMTNode import FPAdd
from .rule_utils import is_not_nan, is_not_zero, is_zero


# proof6: lifeJacket addsub1, addsub2   c2 = +-0 , c1 !=(NaN,+-0) => c1 + c2 =  c1
def match_addSub_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPAdd)):
        return False

    _, a, b = node.children

    b_is_zero = False
    a_is_not_zero = False
    a_is_not_nan = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_not_zero(a, assert_arg):
            a_is_not_zero = True
        if is_zero(b, assert_arg):
            b_is_zero = True

    return a_is_not_nan and a_is_not_zero and b_is_zero


def apply_addSub_2(node, all_asserts, _):
    sub_expr = node.children
    _, a, b = sub_expr
    return a, None
