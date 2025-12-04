from parser.SMTNode import FPMul, FPSub
from .rule_utils import is_neg_zero


# proof in muldivrem3.smt2: lifeJacket muldivrem3  (-0.0 - (-0.0 * y)) = (-0.0 * y)
def match_mul_div_rem_3(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPSub)):
        return False

    r, a, b = node.children

    if not is_neg_zero(a, all_asserts):
        return False

    if not isinstance(b, FPMul):
        return False

    _, b_a, b_b = b.children

    if not is_neg_zero(b_a, all_asserts):
        return False
    else:
        return True


def apply_mul_div_rem_3(node, all_asserts, _):
    _, a, b = node.children
    r, b_a, b_b = b.children

    return FPMul(r, b_a, b_b), None
