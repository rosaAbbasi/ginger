from parser.SMTNode import FPSub
from .rule_utils import is_neg_zero


# proof in simplify10.smt2 lifeJacket simplify10  -0.0 - (-0.0 - x) = x
def match_simplify_10(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPSub)):
        return False

    _, a, b = node.children

    if not is_neg_zero(a, all_asserts):
        return False

    if not (isinstance(b, FPSub)):
        return False

    _, b_a, b_b = b.children

    if not is_neg_zero(b_a, all_asserts):
        return False
    else:
        return True


def apply_simplify_10(node, all_asserts, _):
    _, _, b = node.children
    _, b_a, b_b = b.children
    return b_b, None
