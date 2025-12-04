from parser.SMTNode import FPMul
from .rule_utils import is_infinite, is_zero_all_asserts, get_fp_constant_from_type


# w can be both +zero and -zero
# w=0, w.+∞=NaN and w=0, +∞.w=NaN proofs in IEEE infinity_36.smt2 and infinity_39.smt2
# w=0, w.−∞=NaN and w=0, −∞.w=NaN proofs in IEEE infinity_43.smt2 and infinity_46.smt2
def match_ieee_infinity_36_39_43_46(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPMul):
        return False

    _, a, b = node.children

    if (is_infinite(a, all_asserts) and is_zero_all_asserts(b, all_asserts)) or (
            is_infinite(b, all_asserts) and is_zero_all_asserts(a, all_asserts)):
        return True

    return False


def apply_ieee_infinity_36_39_43_46(node, all_asserts, type_):
    _, a, b = node.children

    return get_fp_constant_from_type(node, type_, "NaN")
