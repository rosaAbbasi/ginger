from parser.SMTNode import FPIsNaN
from .rule_utils import is_nan_constant


# replace (fp.isNaN (_ NaN ...)) with True
def match_true_false(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not isinstance(node, FPIsNaN):
        return False

    nan_arg = node.children[0]

    if is_nan_constant(nan_arg):
        return True

    return False


def apply_true_false(node, all_asserts, _):
    return "true", None
