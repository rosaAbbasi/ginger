from parser.SMTNode import FPMul, FPNeg


# proof in muldivrem1.smt2: lifeJacket muldivrem1   (-1) * x = -x
def match_mul_div_rem_1(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPMul)):
        return False

    r, a, b = node.children

    if not isinstance(a, str):
        return False

    if ((a == "(fp #b1 #b01111111 #b00000000000000000000000)" or
         a == "(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000)")):  # i.e. a==-1.0
        return True

    else:
        return False


def apply_mul_div_rem_1(node, all_asserts, _):
    r, a, b = node.children
    return FPNeg(b), None
