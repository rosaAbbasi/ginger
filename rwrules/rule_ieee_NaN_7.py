from parser.SMTNode import FPNeg
from .rule_utils import is_nan_all_asserts, get_fp_constant_from_type


# −NaN = NaN from rule IEEE NaN_7
def match_ieee_NaN_7(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPNeg):
        return False

    a = node.children[0]

    if is_nan_all_asserts(a, all_asserts):
        return True
    else:
        return False


def apply_ieee_NaN_7(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "NaN")
