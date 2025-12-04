from parser.SMTNode import FPDiv
from .rule_utils import is_pos_zero, is_neg_zero, get_fp_constant_from_type


# +0.0^(−1) = +oo and -0.0^(−1) = -oo  from IEEE infinity_47.smt2
def match_ieee_infinity_47(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPDiv):
        return False

    _, a, b = node.children

    if not isinstance(a, str) or not isinstance(b, str):
        return False

    if ((not a == "(fp #b0 #b01111111 #b00000000000000000000000)") and
            (not a == "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)")):
        return False

    if is_pos_zero(b, all_asserts) or is_neg_zero(b, all_asserts):
        return True
    else:
        return False


def apply_ieee_infinity_47(node, all_asserts, type_):
    _, _, b = node.children

    if is_pos_zero(b, all_asserts):
        return get_fp_constant_from_type(node, type_, "+inf")
    else:
        return get_fp_constant_from_type(node, type_, "-inf")
