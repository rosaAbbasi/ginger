from parser.SMTNode import FPAdd
from .rule_utils import is_zero_all_asserts


# proof in simplify1.smt2 and simplify2.smt2: lifeJacket simplify1 & simplify2   (x + -0.0) = x and (x + +0.0) = x
def match_simplify_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPAdd)):
        return False

    _, a, b = node.children

    if is_zero_all_asserts(b, all_asserts):
        return True
    else:
        return False


def apply_simplify_1(node, all_asserts, _):
    _, a, _ = node.children
    return a, None
