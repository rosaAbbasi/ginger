from parser.SMTNode import FPMul


# proof in simplify14.smt2 lifeJacket simplify14   1.0 * x  = x
def match_simplify_14_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPMul)):
        return False

    _, a, b = node.children

    # if a == 1.0
    if not isinstance(a, str):
        return False

    if (a == "(fp #b0 #b01111111 #b00000000000000000000000)" or
            a == "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000"):
        return True
    else:
        return False


def apply_simplify_14_2(node, all_asserts, _):
    _, _, b = node.children
    return b, None
