import re

from parser.SMTNode import FPGeq, FPLeq, FPNeg
from rwrules.rule_utils import is_nan_constant


# parses an IEEE 754 floating-point value from SMT-LIB syntax
def parse_fp(fp_string):
    # Pattern for standard IEEE 754 bit-string representation
    fp_pattern = re.compile(r"\(fp #b(?P<sign>[01]) #b(?P<exponent>[01]+) #b(?P<significand>[01]+)\)")
    match = fp_pattern.match(fp_string)

    if match:
        sign = match.group("sign")
        exponent = match.group("exponent")
        significand = match.group("significand")
        return sign, exponent, significand

    # Pattern for special floating-point representations
    special_fp_pattern = re.compile(r"\(_ (?P<type>[+-]?(zero|oo)) (?P<exp_bits>\d+) (?P<sig_bits>\d+)\)")
    match = special_fp_pattern.match(fp_string)

    if match:
        fp_type = match.group("type")  # +zero, -zero, +oo, -oo
        exp_bits = int(match.group("exp_bits"))
        sig_bits = int(match.group("sig_bits"))

        # Get maximum exponent value (all ones for infinity)
        all_ones_exp = (1 << exp_bits) - 1
        zero_exp = 0
        zero_sig = "0" * sig_bits  # All zero significand

        if fp_type == "+zero":
            return "0", f"{zero_exp:0{exp_bits}b}", zero_sig
        elif fp_type == "-zero":
            return "1", f"{zero_exp:0{exp_bits}b}", zero_sig
        elif fp_type == "+oo":
            return "0", f"{all_ones_exp:0{exp_bits}b}", zero_sig
        elif fp_type == "-oo":
            return "1", f"{all_ones_exp:0{exp_bits}b}", zero_sig

    return None


# Analyzes an SMT-LIB floating-point constant string to determine if it represents zero, infinity, or NaN
def analyze_smtlib_fp(fp_string):
    fp = parse_fp(fp_string)

    if fp is None:
        return None

    # Extract components
    _, exponent, significand = fp

    # Compute special cases based on IEEE-754 rules
    all_exponent_bits_set = all(bit == "1" for bit in exponent)
    all_exponent_bits_clear = all(bit == "0" for bit in exponent)

    # Check for zero
    is_zero = all_exponent_bits_clear and all(bit == "0" for bit in significand)

    # Check for infinity
    is_infinity = all_exponent_bits_set and all(bit == "0" for bit in significand)

    # Check for NaN (signaling or otherwise)
    is_nan = all_exponent_bits_set and any(bit == "1" for bit in significand)

    return [is_zero, is_infinity, is_nan]


def analyze_boundary_conditions(assert_arg1, assert_arg2):
    lower_bound = assert_arg1.children[1]
    upper_bound = assert_arg2.children[1]

    flip_l = False
    flip_u = False

    if isinstance(lower_bound, FPNeg):
        lower_bound = lower_bound.children[0]
        flip_l = True
    if isinstance(upper_bound, FPNeg):
        upper_bound = upper_bound.children[0]
        flip_u = True

    # Check if either bound is NaN
    if is_nan_constant(lower_bound) or is_nan_constant(upper_bound):
        return False, False, False, False, False

    if not isinstance(lower_bound, str) or not isinstance(upper_bound, str):
        return False, False, False, False, False

    # Parse lower and upper bounds
    lower_fp = parse_fp(lower_bound)
    upper_fp = parse_fp(upper_bound)

    if lower_fp is None or upper_fp is None:
        return None

    # Extract components
    sign_l, exponent_l, significand_l = lower_fp
    sign_u, exponent_u, significand_u = upper_fp

    if flip_l:
        if sign_l == "0":
            sign_l = "1"
        else:
            sign_l = "0"
    if flip_u:
        if sign_u == "0":
            sign_u = "1"
        else:
            sign_u = "0"

    # Convert values to integers for computation
    exp_l, sig_l = int(exponent_l, 2), int(significand_l, 2)
    exp_u, sig_u = int(exponent_u, 2), int(significand_u, 2)

    # Get exponent max (all ones) for NaN and Inf checks
    all_ones_exp = (1 << len(exponent_l)) - 1  # E.g., 8-bit => 255

    # Checking is_not_zero
    is_not_zero = not (
            (isinstance(assert_arg1, FPLeq) or isinstance(assert_arg2, FPGeq)) and
            (exp_l == 0 and sig_l == 0 or exp_u == 0 and sig_u == 0)
    )

    # Detecting zero in the interval
    zero_in_interval = (sign_l == "1" or (exp_l == 0 and sig_l == 0)) and \
                       (sign_u == "0" and (exp_u > 0 or sig_u > 0))

    if zero_in_interval:
        is_not_zero = False

    # Checking if strictly positive or strictly negative
    is_positive = sign_l == "0" and exp_l >= 0  # Lower bound is positive or zero
    is_negative = sign_u == "1"  # Upper bound is negative

    # Checking is_not_infinite
    lb_is_neg_inf = (isinstance(assert_arg1, FPGeq) and exp_l == all_ones_exp and sig_l == 1)

    ub_is_pos_inf = (isinstance(assert_arg2, FPLeq) and exp_u == all_ones_exp and sig_u == 0)

    is_not_infinite = not lb_is_neg_inf and not ub_is_pos_inf

    # Checking is_not_nan (already handled in early return)
    is_not_nan = True

    return is_not_zero, is_not_nan, is_not_infinite, is_positive, is_negative
