from parser.SMTNode import FPAdd
from .rule_utils import is_zero_all_asserts


# proof in simplify1.smt2 and simplify2.smt2: lifeJacket simplify1 & simplify2   ( -0.0 + x) = x and ( +0.0 + x) = x
def match_simplify_1_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPAdd)):
        return False

    _, a, b = node.children

    if is_zero_all_asserts(a, all_asserts):
        return True
    else:
        return False


def apply_simplify_1_2(node, all_asserts, _):
    _, _, b = node.children
    return b, None
