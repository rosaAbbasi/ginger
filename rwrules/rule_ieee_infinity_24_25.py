from parser.SMTNode import FPAdd
from .rule_utils import is_pos_infinity, is_neg_infinity, get_fp_constant_from_type

#  ; ;w=−∞, w+(+∞)= NaN and w=−∞, (+∞)+w= NaN from IEEE infinity_24.smt2 and infinity_25.smt2
def match_ieee_infinity_24_25(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPAdd):
        return False

    _, a, b = node.children

    if is_pos_infinity(a, all_asserts) and is_neg_infinity(b, all_asserts):
        return True

    if is_neg_infinity(a, all_asserts) and is_pos_infinity(b, all_asserts):
        return True
    else:
        return False


def apply_ieee_infinity_24_25(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "NaN")
