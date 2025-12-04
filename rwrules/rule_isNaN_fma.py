from parser.SMTNode import FPFma
from .rule_utils import is_nan, get_fp_constant_from_type


# x== NaN or y== NaN or z== NaN then fma(x, y, z) = NaN, proof in fma_is_nan.smt2
def match_isNaN_fma(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPFma):
        return False

    _, x, y, z = node.children

    is_nan_x = False
    is_nan_y = False
    is_nan_z = False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_nan(x, assert_arg):
            is_nan_x = True
        if is_nan(y, assert_arg):
            is_nan_y = True
        if is_nan(z, assert_arg):
            is_nan_z = True

    return is_nan_x or is_nan_y or is_nan_z


def apply_isNaN_fma(node, all_asserts, type_):
    _, x, y, z = node.children
    return get_fp_constant_from_type(node, type_, "NaN")
