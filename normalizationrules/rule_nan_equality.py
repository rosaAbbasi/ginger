import re

from parser.SMTNode import FPIsNaN, Eq
from rwrules.rule_utils import is_nan_constant


# replace (= u (_ NaN 8 24)) or (= (_ NaN 8 24) u) with (fp.isNaN u)
def match_eq_NaN(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, Eq)):
        return False

    left, right = node.children
    if is_nan_constant(left) or is_nan_constant(right):
        return True
    else:
        return False


def apply_eq_NaN(node, all_asserts, _):
    left, right = node.children
    if is_nan_constant(left):
        return FPIsNaN(right), None
    else:
        return FPIsNaN(left), None
