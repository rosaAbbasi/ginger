from parser.SMTNode import FPAdd, FPMul
from .rule_utils import is_nan_all_asserts, get_fp_constant_from_type


# ;u+NaN = NaN and NaN + u = NaN from rule IEEE NaN_2 and NaN_3
# ;u.NaN = NaN and NaN.u = NaN from rule IEEE NaN_5 and NaN_6
def match_ieee_NaN_2_3_5_6(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPAdd) and not isinstance(node, FPMul):
        return False

    _, a, b = node.children

    if is_nan_all_asserts(a, all_asserts) or is_nan_all_asserts(b, all_asserts):
        return True
    else:
        return False


def apply_ieee_NaN_2_3_5_6(node, all_asserts, type_):
    return get_fp_constant_from_type(node, type_, "NaN")
