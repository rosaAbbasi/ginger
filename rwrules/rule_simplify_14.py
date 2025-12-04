from parser.SMTNode import FPMul


# proof in simplify14.smt2 lifeJacket simplify14  x * 1.0 = x
def match_simplify_14(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPMul)):
        return False

    _, a, b = node.children

    # if b == 1.0
    if not isinstance(b, str):
        return False

    if (b == "(fp #b0 #b01111111 #b00000000000000000000000)" or
            b == "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000"):
        return True
    else:
        return False


def apply_simplify_14(node, all_asserts, _):
    _, a, _ = node.children
    return a, None
