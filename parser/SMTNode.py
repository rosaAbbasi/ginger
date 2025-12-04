import re


def parse_expression(expression):
    expression = re.sub(r'\s+', ' ', expression).strip()

    if expression.startswith("(and"):
        return parse_and(expression)
    elif expression.startswith("(or"):
        return parse_or(expression)
    elif expression.startswith("(not"):
        return parse_not(expression)
    if expression.startswith("(=>"):
        return parse_implies(expression)
    elif expression.startswith("(="):
        return parse_eq(expression)
    elif expression.startswith("(let"):
        return str(expression)
    elif expression.startswith("(forall"):
        return str(expression)
    elif expression.startswith("("):
        return parse_function_application(expression)
    else:
        return str(expression)


def parse_and(expression):
    args = extract_args(expression, "and")
    return And(*[parse_expression(arg) for arg in args])


def parse_or(expression):
    args = extract_args(expression, "or")
    return Or(*[parse_expression(arg) for arg in args])


def parse_not(expression):
    args = extract_args(expression, "not")
    return Not(parse_expression(args[0]))


def parse_eq(expression):
    args = extract_args(expression, "=")
    return Eq(parse_expression(args[0]), parse_expression(args[1]))


def parse_implies(expression):
    args = extract_args(expression, "=>")
    return Implies(parse_expression(args[0]), parse_expression(args[1]))


def parse_function_application(expression):
    function, args = extract_function_and_args(expression)
    parsed_args = [parse_expression(arg) for arg in args]

    if function == "fp.add":
        return FPAdd(*parsed_args)
    elif function == "fp.sub":
        return FPSub(*parsed_args)
    elif function == "fp.mul":
        return FPMul(*parsed_args)
    elif function == "fp.div":
        return FPDiv(*parsed_args)
    elif function == "fp.neg":
        return FPNeg(parsed_args[0])
    elif function == "fp.isNaN":
        return FPIsNaN(parsed_args[0])
    elif function == "fp.isInfinite":
        return FPIsInfinite(parsed_args[0])
    elif function == "fp.sqrt":
        return FPSqrt(*parsed_args)
    elif function == "fp.leq":
        return FPLeq(*parsed_args)
    elif function == "fp.lt":
        return FPLt(*parsed_args)
    elif function == "fp.geq":
        return FPGeq(*parsed_args)
    elif function == "fp.gt":
        return FPGt(*parsed_args)
    elif function == "fp.eq":
        return FPEq(*parsed_args)
    elif function == "fp.fma":
        return FPFma(*parsed_args)
    elif function == "fp.isZero":
        return FPIsZero(parsed_args[0])
    elif function == "fp.isPositive":
        return FPIsPositive(parsed_args[0])
    elif function == "fp.isNegative":
        return FPIsNegative(parsed_args[0])
    elif function == "_ to_fp":
        return ToFP(*parsed_args)
    elif function == "fp.max":
        return FPMax(*parsed_args)
    elif function == "fp.min":
        return FPMin(*parsed_args)
    elif function == "fp.abs":
        return FPAbs(parsed_args[0])
    else:
        return str(expression)


def extract_args(expression, operator):
    expression = expression[len(operator) + 1:-1].strip()
    return split_expressions(expression)


def extract_function_and_args(expression):
    match = re.match(r'^\(\s*([\S\|]+)\s+(.*)\)$', expression)
    if not match:
        raise ValueError(f"Invalid function application: {expression}")
    function = match.group(1)
    args_str = match.group(2).strip()

    args = split_expressions(args_str)

    # Handle special case for `_ to_fp eb sb`
    if function == "_" and len(args) >= 3 and args[0] == "to_fp":
        function = "_ to_fp"
        args = args[1:]

    return function, args


def split_expressions(expression):
    expressions = []
    open_parens = 0
    current_expr = []
    in_token = False  # Track if inside a standalone token

    for i, char in enumerate(expression):
        if char == '(':
            # Start of a nested expression
            open_parens += 1
            current_expr.append(char)
        elif char == ')':
            # End of a nested expression
            open_parens -= 1
            current_expr.append(char)
            if open_parens == 0:
                # If this closes the entire sub-expression, finalize it
                expressions.append(''.join(current_expr).strip())
                current_expr = []
        elif char.isspace() and open_parens == 0:
            # Split only on spaces outside nested parentheses
            if current_expr:
                expressions.append(''.join(current_expr).strip())
                current_expr = []
        else:
            # Part of a token or inside parentheses
            current_expr.append(char)

    # Add any remaining expression (e.g., trailing tokens)
    if current_expr:
        expressions.append(''.join(current_expr).strip())

    return expressions


class SMTNode:
    def __init__(self, command, *children):
        self.command = command
        self.children = list(children)

    def __str__(self):
        return self._to_smtlib()

    def _to_smtlib(self, indent=0):
        indent_str = '  ' * indent
        children_str = ' '.join(
            child._to_smtlib(indent + 1) if isinstance(child, SMTNode) else str(child) for child in self.children)
        return f"{indent_str}({self.command} {children_str})"

    def add_child(self, child):
        self.children.append(child)

    def del_child(self, child):
        self.children.remove(child)

class Float32(SMTNode):
    def __init__(self):
        super().__init__('_ FloatingPoint 8 24')


class Float64(SMTNode):
    def __init__(self):
        super().__init__('_ FloatingPoint 11 53')


class Assert(SMTNode):
    def __init__(self, expression):
        super().__init__('assert', parse_expression(expression))


class DeclareFun(SMTNode):
    def __init__(self, name, arg_types, return_type):
        super().__init__('declare-fun', name, arg_types, return_type)
        self.name = name
        self.arg_types = arg_types
        self.return_type = return_type
        self.type_ = return_type


class DeclareConst(SMTNode):
    def __init__(self, name, type_):
        super().__init__('declare-const', name, type_)
        self.name = name
        self.type_ = type_


class DeclareSort(SMTNode):
    def __init__(self, name, arity):
        super().__init__('declare-sort', name, arity)
        self.name = name
        self.arity = arity


class Constant(SMTNode):
    def __init__(self, value):
        super().__init__('const', value)


class SetOption(SMTNode):
    def __init__(self, option, value):
        super().__init__('set-option', option, value)


class SetLogic(SMTNode):
    def __init__(self, logic):
        super().__init__('set-logic', logic)


class SetInfo(SMTNode):
    def __init__(self, info):
        super().__init__('set-info', info)


class CheckSat(SMTNode):
    def __init__(self):
        super().__init__('check-sat')


class Exit(SMTNode):
    def __init__(self):
        super().__init__('exit')


# New classes for additional commands
class And(SMTNode):
    def __init__(self, *expressions):
        super().__init__('and', *expressions)


class Or(SMTNode):
    def __init__(self, *expressions):
        super().__init__('or', *expressions)


class Not(SMTNode):
    def __init__(self, expression):
        super().__init__('not', expression)


class Eq(SMTNode):
    def __init__(self, left, right):
        super().__init__('=', left, right)


class Implies(SMTNode):
    def __init__(self, left, right):
        super().__init__('=>', left, right)


class RoundingMode(SMTNode):
    def __init__(self, mode):
        super().__init__(mode)


class FPAdd(SMTNode):
    def __init__(self, rounding_mode, left, right):
        super().__init__('fp.add', rounding_mode, left, right)


class FPSub(SMTNode):
    def __init__(self, rounding_mode, left, right):
        super().__init__('fp.sub', rounding_mode, left, right)


class FPMul(SMTNode):
    def __init__(self, rounding_mode, left, right):
        super().__init__('fp.mul', rounding_mode, left, right)


class FPDiv(SMTNode):
    def __init__(self, rounding_mode, left, right):
        super().__init__('fp.div', rounding_mode, left, right)


class FPNeg(SMTNode):
    def __init__(self, value):
        super().__init__('fp.neg', value)


class FPIsNaN(SMTNode):
    def __init__(self, value):
        super().__init__('fp.isNaN', value)


class FPIsInfinite(SMTNode):
    def __init__(self, value):
        super().__init__('fp.isInfinite', value)


class FPIsPositive(SMTNode):
    def __init__(self, value):
        super().__init__('fp.isPositive', value)


class FPIsNegative(SMTNode):
    def __init__(self, value):
        super().__init__('fp.isNegative', value)


class FPSqrt(SMTNode):
    def __init__(self, rounding_mode, value):
        super().__init__('fp.sqrt', rounding_mode, value)


class FPLeq(SMTNode):
    def __init__(self, *operands):
        super().__init__('fp.leq', *operands)


class FPLt(SMTNode):
    def __init__(self, *operands):
        super().__init__('fp.lt', *operands)


class FPGeq(SMTNode):
    def __init__(self, *operands):
        super().__init__('fp.geq', *operands)


class FPGt(SMTNode):
    def __init__(self, *operands):
        super().__init__('fp.gt', *operands)


class FPEq(SMTNode):
    def __init__(self, *operands):
        super().__init__('fp.eq', *operands)


class FPFma(SMTNode):
    def __init__(self, rounding_mode, x, y, z):
        super().__init__('fp.fma', rounding_mode, x, y, z)


class FPIsZero(SMTNode):
    def __init__(self, value):
        super().__init__('fp.isZero', value)


class DefineFun(SMTNode):
    def __init__(self, name, params, return_type, body):
        super().__init__('define-fun', name, params, return_type, body)
        self.name = name
        self.params = params
        self.return_type = return_type
        self.body = body

    def _to_smtlib(self, indent=0):
        indent_str = '  ' * indent
        params_str = ' '.join(
            param._to_smtlib(indent + 1) if isinstance(param, SMTNode) else str(param) for param in self.params)
        body_str = self.body._to_smtlib(indent + 1) if isinstance(self.body, SMTNode) else str(self.body)
        return f"{indent_str}(define-fun {self.name} ({params_str}) {self.return_type} {body_str}"
        # TODO: I removed a parenthesis  at the end. do a cleaner fix later.


class DefineSort(SMTNode):
    def __init__(self, name, params, body):
        super().__init__('define-sort', name, params, body)
        self.name = name
        self.params = params
        self.body = body


class ToFP(SMTNode):
    def __init__(self, rounding_mode, value, exp_bits, sig_bits):
        super().__init__('_ to_fp', rounding_mode, value, exp_bits, sig_bits)


class FPMax(SMTNode):
    def __init__(self, left, right):
        super().__init__('fp.max', left, right)


class FPMin(SMTNode):
    def __init__(self, left, right):
        super().__init__('fp.min', left, right)


class FPAbs(SMTNode):
    def __init__(self, value):
        super().__init__('fp.abs', value)