import re

from .SMTLib_program import SMTLibProgram
from .SMTNode import (Assert, SetLogic, DeclareFun, DeclareConst, SetOption, CheckSat, Exit, FPAdd, FPSub,
                      parse_expression, FPMul, FPDiv, FPNeg, FPIsNaN, FPIsInfinite, FPSqrt, FPLeq, FPLt, FPGeq, FPGt,
                      FPEq, FPIsZero, SetInfo, DefineFun, DefineSort, DeclareSort, FPIsPositive, FPIsNegative, FPFma)


def tokenize_line(line):
    """
    Tokenizes a line of SMT-LIB code, preserving arguments enclosed in |...| as single tokens.
    """
    token_pattern = re.compile(r'\|.*?\||\S+')
    return token_pattern.findall(line)


def remove_comments(line):
    if ';' in line:

        before_comment, after_comment = line.split(';', 1)

        if before_comment.count('|') % 2 == 0:
            # If there is an even number of `|` before the `;`, it’s outside a block
            return before_comment.strip()

    # If no semicolon or if it's within `|...|`, return the line as is
    return line.strip()


def handle_define_fun(expression, program):
    tokens = expression.split()
    name = tokens[1]

    params_start_idx = expression.find('(', expression.find(name))
    params_end_idx = expression.find(')', params_start_idx)

    # Extract the parameters, return type, and body
    params_str = expression[params_start_idx:params_end_idx + 1]
    remaining = expression[params_end_idx + 1:].strip()

    return_type, body = remaining.split(' ', 1)

    params = split_expressions(params_str[1:-1])  # Remove outer parentheses for parameter parsing
    program.add_command(DefineFun(name, params, return_type, parse_expression(body)))


def parse_smtlib_file(file_path):
    print(">>>>>>>>>>>>>>>>> parsing: " + file_path)
    program = SMTLibProgram()

    # Regular expression to match empty lines or lines with only whitespace (including spaces, tabs, etc.)
    empty_line_pattern = re.compile(r'^\s*$')

    with open(file_path, 'r') as f:
        multi_line_expression = None
        for line in f:
            line = line.strip()
            line = remove_comments(line)
            # Skip comments, empty lines, and lines with only whitespace
            if line.startswith(';') or not line or empty_line_pattern.match(line):
                continue

            # Handle multi-line expressions (assert or set-info or declare-fun)
            if multi_line_expression is not None:
                multi_line_expression.append(line)
                open_paren_count += line.count('(')
                close_paren_count += line.count(')')

                if open_paren_count == close_paren_count:
                    expression = ' '.join(multi_line_expression)
                    if current_command == 'assert':
                        end_index = expression.rfind(')')
                        expression = expression[len('(assert '):end_index].strip()
                        program.add_command(Assert(expression))
                    elif current_command == 'set-info':
                        info_content = expression[len('(set-info '):-1].strip()
                        program.add_command(SetInfo(info_content))
                    elif current_command == 'declare-fun':
                        tokens = expression.split()
                        name = tokens[1]
                        params_start_idx = expression.find('(', expression.find(name))
                        params_end_idx = expression.find(')', params_start_idx)
                        params = expression[params_start_idx:params_end_idx + 1]
                        return_type = expression[params_end_idx + 1:-1].strip()
                        program.add_command(DeclareFun(name, params, return_type))
                    elif current_command == 'define-fun':
                        handle_define_fun(expression, program)

                    # Reset multi-line tracking
                    multi_line_expression = None
                    open_paren_count = 0
                    close_paren_count = 0
                    current_command = None
                continue

            if line.startswith('(declare-sort'):
                tokens = line.split()
                name = tokens[1]
                arity = int(tokens[2].strip(')'))
                program.add_command(DeclareSort(name, arity))
                continue

            if line.startswith('(assert'):
                multi_line_expression = [line]
                open_paren_count = line.count('(')
                close_paren_count = line.count(')')
                current_command = 'assert'
                if open_paren_count == close_paren_count:
                    end_index = line.rfind(')')
                    expression = line[len('(assert '):end_index].strip()
                    program.add_command(Assert(expression))
                    multi_line_expression = None
                    open_paren_count = 0
                    close_paren_count = 0
                    current_command = None
                continue

            if line.startswith('(set-info'):
                multi_line_expression = [line]
                open_paren_count = line.count('(')
                close_paren_count = line.count(')')
                current_command = 'set-info'
                if open_paren_count == close_paren_count:
                    info_content = line[len('(set-info '):-1].strip()
                    program.add_command(SetInfo(info_content))
                    multi_line_expression = None
                    open_paren_count = 0
                    close_paren_count = 0
                    current_command = None
                continue

            if line.startswith('(declare-fun'):
                multi_line_expression = [line]
                open_paren_count = line.count('(')
                close_paren_count = line.count(')')
                current_command = 'declare-fun'

                if open_paren_count == close_paren_count:
                    # Handle single-line declare-fun
                    tokens = line.split()
                    name = tokens[1]
                    params_start_idx = line.find('(', line.find(name))
                    params_end_idx = line.find(')', params_start_idx)
                    params = line[params_start_idx:params_end_idx + 1]
                    return_type = line[params_end_idx + 1:-1].strip()
                    program.add_command(DeclareFun(name, params, return_type))

                    # Reset multi-line tracking
                    multi_line_expression = None
                    open_paren_count = 0
                    close_paren_count = 0
                    current_command = None
                continue

            if line.startswith('(define-fun'):
                multi_line_expression = [line]
                open_paren_count = line.count('(')
                close_paren_count = line.count(')')
                current_command = 'define-fun'

                if open_paren_count == close_paren_count:
                    # Single-line define-fun
                    handle_define_fun(' '.join(multi_line_expression), program)
                    multi_line_expression = None
                    open_paren_count = 0
                    close_paren_count = 0
                    current_command = None
                continue

            tokens = tokenize_line(line)
            if not tokens:
                continue

            command = tokens[0]
            args = tokens[1:]

            if command.startswith('(set-logic'):
                logic = args[0].rstrip(")")
                program.add_command(SetLogic(logic))

            elif line.startswith('(declare-fun'):
                name = args[0]

                params_start_idx = line.find('(', line.find(name))
                params_end_idx = line.find(')', params_start_idx)

                # Extract the parameters, return type
                params = line[params_start_idx:params_end_idx + 1]
                return_type = line[params_end_idx + 1:len(line) - 1].strip()

                program.add_command(DeclareFun(name, params, return_type))

            # FIXME we probably don't need this check
            elif command.startswith('(define-fun'):

                name = args[0]

                params_start_idx = line.find('(', line.find(name))
                params_end_idx = line.find(')', params_start_idx)

                # Extract the parameters, return type, and body
                params_str = line[params_start_idx:params_end_idx + 1]
                remaining = line[params_end_idx + 1:].strip()

                return_type, body = remaining.split(' ', 1)

                params = split_expressions(params_str[1:-1])  # Remove outer parentheses for parameter parsing
                program.add_command(DefineFun(name, params, return_type, parse_expression(body)))

            elif command.startswith('(declare-const'):
                name = args[0]
                type_ = " ".join(args[1:])
                type_ = type_[:len(type_)-1]
                program.add_command(DeclareConst(name, type_))

            elif command.startswith('(set-option'):
                option = args[0]
                value = args[1].strip(')')
                program.add_command(SetOption(option, value))

            elif command.startswith('(check-sat'):
                program.add_command(CheckSat())

            elif command.startswith('(exit'):
                program.add_command(Exit())

            elif command.startswith('(define-sort'):

                name = args[0]
                params_start_idx = line.find('(', line.find(name))
                params_end_idx = line.find(')', params_start_idx)

                # Extract the parameters, return type
                params = line[params_start_idx:params_end_idx + 1]
                body = line[params_end_idx + 1:len(line) - 1].strip()

                program.add_command(DefineSort(name, params, body))

    return program


def parse_function_application(expression):
    function, args = extract_function_and_args(expression)
    parsed_args = [parse_expression(arg) for arg in args]

    rounding_mode = None
    if function.startswith("fp."):
        rounding_mode = parsed_args[0]
        parsed_args = parsed_args[1:]

    if function == "fp.add":
        return FPAdd(rounding_mode, *parsed_args)
    elif function == "fp.sub":
        return FPSub(rounding_mode, *parsed_args)
    elif function == "fp.mul":
        return FPMul(rounding_mode, *parsed_args)
    elif function == "fp.div":
        return FPDiv(rounding_mode, *parsed_args)
    elif function == "fp.fma":
        return FPFma(rounding_mode, *parsed_args)
    elif function == "fp.neg":
        return FPNeg(parsed_args[0])
    elif function == "fp.isNaN":
        return FPIsNaN(parsed_args[0])
    elif function == "fp.isInfinite":
        return FPIsInfinite(parsed_args[0])
    elif function == "fp.sqrt":
        return FPSqrt(rounding_mode, parsed_args[0])
    elif function == "fp.leq":
        return FPLeq(parsed_args[0], parsed_args[1])
    elif function == "fp.lt":
        return FPLt(parsed_args[0], parsed_args[1])
    elif function == "fp.geq":
        return FPGeq(parsed_args[0], parsed_args[1])
    elif function == "fp.gt":
        return FPGt(parsed_args[0], parsed_args[1])
    elif function == "fp.eq":
        return FPEq(parsed_args[0], parsed_args[1])
    elif function == "fp.isZero":
        return FPIsZero(parsed_args[0])
    elif function == "fp.isPositive":
        return FPIsPositive(parsed_args[0])
    elif function == "fp.isNegative":
        return FPIsNegative(parsed_args[0])
    else:
        return str(expression)


def extract_args(expression, operator):
    expression = expression[len(operator) + 1:-1].strip()
    return split_expressions(expression)


def extract_function_and_args(expression):
    match = re.match(r'^\((\S+)\s(.*)\)$', expression)
    if not match:
        raise ValueError(f"Invalid function application: {expression}")
    function = match.group(1)
    args_str = match.group(2).strip()
    args = split_expressions(args_str)
    return function, args


def split_expressions(expression):
    expressions = []
    open_parens = 0
    current_expr = []
    for char in expression:
        if char == '(':
            open_parens += 1
        elif char == ')':
            open_parens -= 1
        current_expr.append(char)
        if open_parens == 0 and char == ' ':
            expressions.append(''.join(current_expr).strip())
            current_expr = []
    if current_expr:
        expressions.append(''.join(current_expr).strip())
    return expressions
