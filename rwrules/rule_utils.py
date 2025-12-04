import re

import struct

from parser.SMTNode import Not, FPIsZero, FPIsNaN, FPIsInfinite, FPIsNegative, FPLt, FPIsPositive, FPGt, FPLeq, FPGeq, \
    Eq, FPEq


def explicitly_asserts_not(expr, value, condition_type):
    if isinstance(expr, Not) and isinstance(expr.children[0], condition_type) and expr.children[0].children[0] == value:
        return True
    if (isinstance(expr, Not) and isinstance(expr.children[0], Eq) and condition_type == FPIsNaN and
            expr.children[0].children[0] == value):
        second_arg = expr.children[0].children[1]
        if isinstance(second_arg, str) and second_arg.startswith("(_ NaN"):
            return True
    return False


def explicitly_asserts(expr, value, condition_type):
    if isinstance(expr, condition_type) and expr.children[0] == value:
        return True
    return False


def explicitly_asserts_multi_value(expr, values, condition_type):
    if not isinstance(expr, condition_type):
        return False

    if not isinstance(values, list):
        raise TypeError("The 'values' parameter must be a list.")

    if hasattr(expr, 'children') and len(expr.children) != len(values):
        raise ValueError("Number of values and expression children do not match.")

    for i, value in enumerate(values):
        if expr.children[i] != value:
            return False
    return True


# zero
def is_neg_zero_constant(value):
    if isinstance(value, str) and (value.startswith("(_ -zero") or
                                   value.startswith(
                                       "(fp #b1 #b00000000 #b00000000000000000000000)") or  # (_ -zero 8 24)
                                   value.startswith(
                                       "(fp #b1 #b00000000000 #b0000000000000000000000000000000000000000000000000000)")):  # # (_ -zero 11 53)
        return True
    else:
        return False


def is_pos_zero_constant(value):
    if isinstance(value, str) and (value.startswith("(_ +zero") or
                                   value.startswith(
                                       "(fp #b0 #b00000000 #b00000000000000000000000)") or  # (_ +zero 8 24)
                                   value.startswith(
                                       "(fp #b0 #b00000000000 #b0000000000000000000000000000000000000000000000000000)")):  # (_ +zero 11 53)
        return True
    else:
        return False


def is_zero_constant(value):
    if is_neg_zero_constant(value) or is_pos_zero_constant(value):
        return True
    else:
        return False


def is_neg_zero(value, all_asserts):
    if is_neg_zero_constant(value):
        return True

    fp_is_zero = False
    fp_is_neg = False
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if explicitly_asserts(assert_arg, value, FPIsZero):
            fp_is_zero = True
        if is_negative(value, assert_arg):
            fp_is_neg = True

    return fp_is_zero and fp_is_neg


def is_pos_zero(value, all_asserts):
    if is_pos_zero_constant(value):
        return True

    fp_is_zero = False
    fp_is_pos = False
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if explicitly_asserts(assert_arg, value, FPIsZero):
            fp_is_zero = True
        if is_positive(value, assert_arg):
            fp_is_pos = True

    return fp_is_zero and fp_is_pos


def is_zero(value, assert_arg):
    if explicitly_asserts(assert_arg, value, FPIsZero) or is_zero_constant(value):
        return True
    else:
        return False


def is_not_zero(value, assert_arg):
    if is_zero(value, assert_arg):
        return False
    if ((isinstance(value, str) and value.startswith("(fp #b") and not is_zero_constant(value)) or
            explicitly_asserts_not(assert_arg, value, FPIsZero)):
        return True
    else:
        return False


def is_not_pos_zero(value, assert_arg):
    # TODO check in benchmarks if (not eq +zero) and (not eq -zero) ever happen at the same time,
    #  if so implement this and add a (is_not_pos_zero and is_not_neg_zero) check where there is a is_not_zero
    pass


def is_not_neg_zero(value, assert_arg):
    # TODO check in benchmarks if (not eq +zero) and (not eq -zero) ever happen at the same time,
    #  if so implement this and add a (is_not_pos_zero and is_not_neg_zero) check where there is a is_not_zero
    pass


def is_zero_all_asserts(value, all_asserts):
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_zero(value, assert_arg):
            return True
    return False


# NaN
def is_nan_constant(value):
    NAN_PATTERNS = {
        "qNaN": re.compile(r"\(fp #b[01] #b1{8,11} #b1[01]{22,52}\)"),
        "sNaN": re.compile(r"\(fp #b[01] #b1{8,11} #b0[01]*1[01]*\)"),
    }

    if (isinstance(value, str) and
            (re.match(r"\(\s*_ +NaN", value) or NAN_PATTERNS["qNaN"].match(value) or NAN_PATTERNS["sNaN"].match(
                value))):
        return True
    else:
        return False


def is_nan(value, assert_arg):
    if is_nan_constant(value):
        return True
    elif isinstance(value, str) and value.startswith("(fp #b"):
        return False
    else:
        if explicitly_asserts(assert_arg, value, FPIsNaN):
            return True


def is_nan_all_asserts(value, all_asserts):
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_nan(value, assert_arg):
            return True
    return False


def is_not_nan(value, assert_arg):
    if is_nan(value, assert_arg):
        return False
    if (explicitly_asserts_not(assert_arg, value, FPIsNaN) or
            (isinstance(value, str) and value.startswith("(fp #b") and not is_nan_constant(value))):
        return True
    else:
        return False


# infinity
def is_pos_inf_constant(value):
    if isinstance(value, str) and (value.startswith("(_ +oo") or
                                   value.startswith("(fp #b0 #b11111111 #b00000000000000000000000)") or  # +oo 8 24"
                                   value.startswith(
                                       "(fp #b0 #b11111111111 #b0000000000000000000000000000000000000000000000000000)")):  # +oo 11 53
        return True
    else:
        return False


def is_neg_inf_constant(value):
    if isinstance(value, str) and (value.startswith("(_ -oo") or
                                   value.startswith("(fp #b1 #b11111111 #b00000000000000000000000)") or  # -oo 8 24"
                                   value.startswith(
                                       "(fp #b1 #b11111111111 #b0000000000000000000000000000000000000000000000000000)")):  # -oo 11 53
        return True
    else:
        return False


def is_pos_infinity(value, all_asserts):
    if is_pos_inf_constant(value):
        return True

    is_infinite_v = False
    is_positive_v = False
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if explicitly_asserts(assert_arg, value, FPIsInfinite):
            is_infinite_v = True
        if is_positive(value, assert_arg):
            is_positive_v = True
    return is_infinite_v and is_positive_v


def is_not_pos_infinity(value, all_asserts):
    if isinstance(value, str) and value.startswith("(fp #b") and not is_pos_inf_constant(value):
        return True
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if (is_nan(value, assert_arg) or is_zero(value, assert_arg) or
                explicitly_asserts_not(assert_arg, value, FPIsInfinite)):
            return True
        if (isinstance(assert_arg, Not) and isinstance(assert_arg.children[0], (FPEq, Eq)) and
                assert_arg.children[0].children[0] == value):
            second_arg = assert_arg.children[0].children[1]
            if is_pos_inf_constant(second_arg):
                return True
    if is_pos_infinity(value, all_asserts): return False
    if is_neg_infinity(value, all_asserts): return True

    return False


def is_neg_infinity(value, all_asserts):
    if is_neg_inf_constant(value):
        return True

    is_infinite_v = False
    is_negative_v = False
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if explicitly_asserts(assert_arg, value, FPIsInfinite):
            is_infinite_v = True
        if is_negative(value, assert_arg):
            is_negative_v = True

    return is_infinite_v and is_negative_v


def is_not_neg_infinity(value, all_asserts):
    if isinstance(value, str) and value.startswith("(fp #b") and not is_neg_inf_constant(value):
        return True
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if (is_nan(value, assert_arg) or is_zero(value, assert_arg) or
                explicitly_asserts_not(assert_arg, value, FPIsInfinite)):
            return True
        if (isinstance(assert_arg, Not) and isinstance(assert_arg.children[0], (FPEq, Eq)) and
                assert_arg.children[0].children[0] == value):
            second_arg = assert_arg.children[0].children[1]
            if is_neg_inf_constant(second_arg):
                return True
    if is_neg_infinity(value, all_asserts): return False
    if is_pos_infinity(value, all_asserts): return True

    return False


def is_infinite(value, all_asserts):
    if is_neg_inf_constant(value) or is_pos_inf_constant(value):
        return True
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if explicitly_asserts(assert_arg, value, FPIsInfinite):
            return True
    return False


# TODO check in benchmarks if (not eq +oo) and (not eq -oo) ever happen at the same time,
#  if so add a (is_not_pos_inf and is_not_neg_inf) check at where is_not_infinite is called
def is_not_infinite(value, assert_arg):
    if is_neg_inf_constant(value) or is_pos_inf_constant(value):
        return False
    if isinstance(value, str) and value.startswith("(fp #b"):
        return True
    if explicitly_asserts_not(assert_arg, value, FPIsInfinite):
        return True
    if explicitly_asserts(assert_arg, value, FPIsInfinite):
        return False
    if is_nan(value, assert_arg) or is_zero(value, assert_arg):
        return True
    return False


# sign
def is_negative_constant(value):
    return isinstance(value, str) and value.startswith("(fp #b1") and not is_nan_constant(value)


def is_positive_constant(value):
    return isinstance(value, str) and value.startswith("(fp #b0") and not is_nan_constant(value)


def is_positive(value, assert_arg):
    if is_positive_constant(value):
        return True
    if explicitly_asserts(assert_arg, value, FPIsPositive):
        return True
    if not isinstance(assert_arg, (FPGt, FPGeq)):
        return False

    gt_arg1, gt_arg2 = assert_arg.children
    if gt_arg1 == value:
        if is_positive_constant(gt_arg2):
            return True
        elif isinstance(assert_arg, FPGt) and is_neg_zero_constant(gt_arg2):
            return True
    else:
        False


def is_negative(value, assert_arg):
    if is_negative_constant(value):
        return True
    if explicitly_asserts(assert_arg, value, FPIsNegative):
        return True
    if not isinstance(assert_arg, (FPLt, FPLeq)):
        return False

    lt_arg1, lt_arg2 = assert_arg.children
    if lt_arg1 == value:
        if is_negative_constant(lt_arg2):
            return True
        elif isinstance(assert_arg, FPLt) and is_pos_zero_constant(lt_arg2):
            return True
    else:
        False


def is_positive_all_asserts(value, all_asserts):
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_positive(value, assert_arg):
            return True
    return False


def is_negative_all_asserts(value, all_asserts):
    for assertion in all_asserts:
        assert_arg = assertion.children[0]
        if is_negative(value, assert_arg):
            return True
    return False


def get_floating_point_constant(type_: str, constant: str):
    mapping = {
        "Float32": {"-1.0": "(fp #b1 #b01111111 #b00000000000000000000000)",
                    "+1.0": "(fp #b0 #b01111111 #b00000000000000000000000)", "+zero": "(_ +zero 8 24)",
                    "-zero": "(_ -zero 8 24)", "+inf": "(_ +oo 8 24)", "-inf": "(_ -oo 8 24)", "NaN": "(_ NaN 8 24)"},
        "(_ FloatingPoint 8 24)": {"-1.0": "(fp #b1 #b01111111 #b00000000000000000000000)",
                                   "+1.0": "(fp #b0 #b01111111 #b00000000000000000000000)", "+zero": "(_ +zero 8 24)",
                                   "-zero": "(_ -zero 8 24)", "+inf": "(_ +oo 8 24)", "-inf": "(_ -oo 8 24)",
                                   "NaN": "(_ NaN 8 24)"},
        "Float64": {"-1.0": "(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000)",
                    "+1.0": "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)",
                    "+zero": "(_ +zero 11 53)", "-zero": "(_ -zero 11 53)", "+inf": "(_ +oo 11 53)",
                    "-inf": "(_ -oo 11 53)", "NaN": "(_ NaN 11 53)"},
        "(_ FloatingPoint 11 53)": {
            "-1.0": "(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000)",
            "+1.0": "(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000)",
            "+zero": "(_ +zero 11 53)", "-zero": "(_ -zero 11 53)", "+inf": "(_ +oo 11 53)", "-inf": "(_ -oo 11 53)",
            "NaN": "(_ NaN 11 53)"}
    }

    return mapping.get(type_, {}).get(constant)


def get_fp_constant_from_type(node, type_: str, constant: str):
    res = get_floating_point_constant(type_, constant)
    if res:
        return res, None
    else:
        return node, None


def is_gt(v, value, assert_arg):
    if isinstance(assert_arg, (FPGt, FPGeq)) and assert_arg.children[0] == v:
        lb = assert_arg.children[1]
        if isinstance(assert_arg, FPGt):
            if greater_than_or_equal(lb, value):
                return True
        else:
            if greater_than(lb, value):
                return True
    return False


def parse_fp_string(fp_str):
    # Match the expected format
    pattern = r"\(fp\s+#b([01])\s+#b([01]{8,11})\s+#b([01]{23,52})\)"
    if not isinstance(fp_str, str):
        return None, None
    match = re.fullmatch(pattern, fp_str.strip())

    if not match:
        print(f"Invalid format: {fp_str}")
        return None, None

    sign_str, exponent_str, mantissa_str = match.groups()
    total_bits = 1 + len(exponent_str) + len(mantissa_str)

    if total_bits == 32:
        # Float32
        sign = int(sign_str, 2)
        exponent = int(exponent_str, 2)
        mantissa = int(mantissa_str, 2)
        binary_str = f"{sign:1b}{exponent:08b}{mantissa:023b}"
        byte_value = int(binary_str, 2).to_bytes(4, byteorder='big')
        value = struct.unpack('>f', byte_value)[0]
    elif total_bits == 64:
        # Float64
        sign = int(sign_str, 2)
        exponent = int(exponent_str, 2)
        mantissa = int(mantissa_str, 2)
        binary_str = f"{sign:1b}{exponent:011b}{mantissa:052b}"
        byte_value = int(binary_str, 2).to_bytes(8, byteorder='big')
        value = struct.unpack('>d', byte_value)[0]
    else:
        print(f"Unsupported format (not Float32 or Float64): {fp_str}")
        return None, None

    return total_bits, value


def greater_than(fp1, fp2):
    bits1, val1 = parse_fp_string(fp1)
    bits2, val2 = parse_fp_string(fp2)

    if val1 is None or val2 is None:
        return False

    if bits1 != bits2:
        print("Mismatched types (Float32 vs Float64).")
        return False

    return val1 > val2


def greater_than_or_equal(fp1, fp2):
    bits1, val1 = parse_fp_string(fp1)
    bits2, val2 = parse_fp_string(fp2)

    if val1 is None or val2 is None:
        return False

    if bits1 != bits2:
        print("Mismatched types (Float32 vs Float64).")
        return False

    return val1 >= val2
