from parser.SMTLib_program import get_type
from parser.SMTNode import FPDiv, FPIsInfinite
from .rule_utils import is_gt, is_not_infinite


#  x != infinity , x > 9.99999940e-01 or 9.9999999999999989e-01 , y/x = infinite => y = infinite
def match_isInfinite_div(node, all_asserts, added_asserts=[]):
    all_asserts.extend(added_asserts)

    if not (isinstance(node, FPIsInfinite) and isinstance(node.children[0], FPDiv)):
        return False

    _, numerator, denominator = node.children[0].children

    d_is_not_infinite = False
    d_is_gt = False
    value32 = "(fp #b0 #b01111110 #b11111111111111111111111)"  # 9.99999940e-01 in Float32
    value64 = "(fp #b0 #b01111111110 #b1111111111111111111111111111111111111111111111111111)"  # 9.9999999999999989e-01 in float64

    type_ = get_type(all_asserts)
    if type_ == "Float32" or type_ == "(_ FloatingPoint 8 24)":
        value = value32
    elif type_ == "Float64" or type_ == "(_ FloatingPoint 11 53)":
        value = value64
    else:
        return False

    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_not_infinite(denominator, assert_arg):
            d_is_not_infinite = True
        if is_gt(denominator, value, assert_arg):
            d_is_gt = True

    return d_is_gt and d_is_not_infinite


def apply_isInfinite_div(node, all_asserts, _):
    _, numerator, denominator = node.children[0].children
    return FPIsInfinite(numerator), None
