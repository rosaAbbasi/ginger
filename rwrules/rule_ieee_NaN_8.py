from parser.SMTNode import FPDiv
from .rule_utils import is_nan_all_asserts, get_fp_constant_from_type


# ;NaN^−1 = NaN from IEEE NaN_8
def match_ieee_NaN_8(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPDiv):
        return False

    _, a, b = node.children

    if not isinstance(b, str):
        return False

    if not is_nan_all_asserts(b, all_asserts):
        return False

    if (a == "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)" or
            a == "(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000)" or
            a == "(fp #b0 #b01111111 #b00000000000000000000000)" or
            a == "(fp #b1 #b01111111 #b00000000000000000000000)"):
        return True
    else:
        return False


def apply_ieee_NaN_8(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "NaN")
