from parser.SMTNode import FPAdd, FPSub
from .rule_utils import is_neg_zero


# proof7: lifeJacket addsub6   x - (-0.0 - y) = (x + y)
def match_addSub_6(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPSub)):
        return False

    r, a, b = node.children

    if not (isinstance(b, FPSub)):
        return False

    b_r, b_a, b_b = b.children

    if not (isinstance(b_a, str)):
        return False

    # if the first argument of the inner subtraction is negative zero
    if is_neg_zero(b_a, all_asserts):
        return True


def apply_addSub_6(node, all_asserts, _):
    r, a, b = node.children
    _, _, b_b = b.children
    return FPAdd(r, a, b_b), None
