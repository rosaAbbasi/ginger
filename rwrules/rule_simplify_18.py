from parser.SMTNode import FPDiv
from .rule_utils import is_not_infinite, is_not_nan, is_not_zero, get_fp_constant_from_type


# proof in simplify18.smt2 lifeJacket simplify18: x!=NaN, x!=+oo, x!=-oo, x != +0.0, x!=-0.0 => x/x = 1.0
def match_simplify_18(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPDiv)):
        return False

    _, a, b = node.children

    if a != b:
        return False

    a_is_not_zero = False
    a_is_not_nan = False
    a_is_not_infinite = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_nan(a, assert_arg):
            a_is_not_nan = True
        if is_not_zero(a, assert_arg):
            a_is_not_zero = True
        if is_not_infinite(a, assert_arg):
            a_is_not_infinite = True

    return a_is_not_nan and a_is_not_zero and a_is_not_infinite


def apply_simplify_18(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "+1.0")
