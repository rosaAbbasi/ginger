from parser.SMTNode import FPSub
from .rule_utils import get_fp_constant_from_type, is_not_nan, is_not_infinite


# proof in simplify13.smt2 lifeJacket simplify13:  x != NaN  and x != +-oo ==> (x - x) = +0.0
def match_simplify_13(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPSub)):
        return False

    _, a, b = node.children

    if a != b:
        return False

    a_is_not_nan = False
    a_is_not_infinite = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinite = True

    return a_is_not_nan and a_is_not_infinite


def apply_simplify_13(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "+zero")
