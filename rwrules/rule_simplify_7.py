from parser.SMTNode import FPSub
from .rule_utils import is_zero_all_asserts


# proof in simplify7.smt2 and simplify8.smt2 lifeJacket simplify7 & simplify8   (x - +0.0) = x  and (x - -0.0) = x
def match_simplify_7(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPSub)):
        return False

    _, a, b = node.children

    if is_zero_all_asserts(b, all_asserts):
        return True
    else:
        return False


def apply_simplify_7(node, all_asserts, _):
    _, a, _ = node.children
    return a, None
