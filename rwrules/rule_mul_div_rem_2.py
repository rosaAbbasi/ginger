from parser.SMTNode import FPMul, FPSub
from .rule_utils import is_neg_zero


# proof in muldivrem2.smt2: lifeJacket muldivrem2   (-0.0 - x) * (-0.0 - y) = x * y (rounding modes should be RNE)
def match_mul_div_rem_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPMul)):
        return False

    r, a, b = node.children
    if not (isinstance(a, FPSub)) or not (isinstance(b, FPSub)):
        return False

    _, a_a, a_b = a.children
    _, b_a, b_b = b.children

    if is_neg_zero(a_a, all_asserts) and is_neg_zero(b_a, all_asserts):
        return True
    else:
        return False


def apply_mul_div_rem_2(node, all_asserts, _):
    r, a, b = node.children
    _, _, a_b = a.children
    _, _, b_b = b.children

    return FPMul(r, a_b, b_b), None
