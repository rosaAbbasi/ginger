from parser.SMTNode import FPDiv, FPSub
from .rule_utils import is_zero, is_not_nan, is_not_infinite, is_not_zero, get_fp_constant_from_type


# proof in simplify19.smt2, lifeJacket simplify19, ; c==0, x!= NaN, x!=+-0, x!= +-oo => (x / (c-x)) = -1.0
def match_simplify_19(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPDiv)):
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
    a_is_not_zero = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True

        if is_zero(b_a, assert_arg):
            b_a_is_zero = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinity = True
        if is_not_zero(a, assert_arg):
            a_is_not_zero = True

    return b_a_is_zero and a_is_not_nan and a_is_not_infinity and a_is_not_zero


def apply_simplify_19(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "-1.0")
