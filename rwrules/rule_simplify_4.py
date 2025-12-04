from parser.SMTNode import FPAdd, FPSub
from .rule_utils import get_fp_constant_from_type, is_not_nan, is_zero, is_not_infinite


# proof in simplify4.smt2, lifeJacket simplify4, c= +-0.0, x!= +-oo, x!=nan => x + (c - x) = +0.0
def match_simplify_4(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPAdd)):
        return False

    _, a, b = node.children

    if not (isinstance(b, FPSub)):
        return False

    _, b_a, b_b = b.children

    if a != b_b:
        return False

    b_a_is_zero = False
    a_is_not_nan = False
    a_is_not_infinity = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_zero(b_a, assert_arg):
            b_a_is_zero = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinity = True

    return b_a_is_zero and a_is_not_nan and a_is_not_infinity


def apply_simplify_4(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "+zero")
