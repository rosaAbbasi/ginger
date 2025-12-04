from parser.SMTNode import FPMul, FPNeg


# proof in muldivrem1.smt2: lifeJacket muldivrem1   x * (-1.0) = -x
def match_mul_div_rem_1_2(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)
    if not (isinstance(node, FPMul)):
        return False

    r, a, b = node.children

    if not isinstance(b, str):
        return False

    if ((b == "(fp #b1 #b01111111 #b00000000000000000000000)" or
         b == "(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000)")):  # i.e. b==-1.0
        return True

    else:
        return False


def apply_mul_div_rem_1_2(node, all_asserts, _):
    r, a, b = node.children
    return FPNeg(a), None
