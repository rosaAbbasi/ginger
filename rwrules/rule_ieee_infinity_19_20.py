from parser.SMTNode import FPNeg
from .rule_utils import is_pos_infinity, is_neg_infinity, get_fp_constant_from_type


#  −(+∞)= −∞ and -(-∞)= +∞ from IEEE infinity_19.smt2 and infinity_20.smt2
def match_ieee_infinity_19_20(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPNeg):
        return False

    a = node.children[0]

    if not isinstance(a, str):
        return False

    if not is_pos_infinity(a, all_asserts) and not is_neg_infinity(a, all_asserts):
        return False
    else:
        return True


def apply_ieee_infinity_19_20(node, all_asserts, type_):
    a = node.children[0]
    if is_pos_infinity(a, all_asserts):
        return get_fp_constant_from_type(node, type_, "-inf")
    elif is_neg_infinity(a, all_asserts):
        return get_fp_constant_from_type(node, type_, "+inf")
