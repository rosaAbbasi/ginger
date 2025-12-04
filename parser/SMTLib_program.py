import re

from utils.smtlib_fp_analyzer import analyze_smtlib_fp, analyze_boundary_conditions
from .SMTNode import (SMTNode, Assert, CheckSat, Exit, DeclareConst, DeclareFun, DefineSort, Eq, FPEq, DefineFun,
                      FPGt, FPLt, FPGeq, FPLeq)


def contains_float32_literal(s):
    pattern = r'\(fp\s+#b[01]\s+#b[01]{8}\s+#b[01]{23}\)'
    return re.search(pattern, s) is not None


def contains_float64_literal(s):
    pattern = r'\(fp\s+#b[01]\s+#b[01]{11}\s+#b[01]{52}\)'
    return re.search(pattern, s) is not None


def get_type(nodes):
    for n in nodes:
        if contains_float64_literal(str(n)):
            return "Float64"
        elif contains_float32_literal(str(n)):
            return "Float32"
        else:
            continue

    for i in range(len(nodes)):
        node = nodes[i]
        if isinstance(node, DeclareConst) and node.type_ != "Bool":
            return node.type_
        elif isinstance(node, DeclareFun) and node.type_ != "Bool":
            return node.return_type
        elif isinstance(node, DefineSort) and node.body != "Bool":
            return node.body
        else:
            continue
    for n in nodes:
        if "Float32" in str(n) or re.search(r"\(_ .* 8 24\)", str(n)):
            return "Float32"
        elif "Float64" in str(n) or re.search(r"\(_ .* 11 53\)", str(n)):
            return "Float64"
        else:
            continue
    return None


class SMTLibProgram:

    def __init__(self):
        self.root = SMTNode('program')
        self.applied_rules = []

    def add_command(self, command):
        self.root.add_child(command)

    def del_command(self, command):
        self.root.del_child(command)

    def __str__(self):
        return '\n'.join(child._to_smtlib(0) for child in self.root.children)

    def get_all_assertions(self):
        def collect_assertions(node, asserts):
            if isinstance(node, Assert):
                asserts.append(node)
            if isinstance(node, SMTNode):
                for child in node.children:
                    collect_assertions(child, asserts)

        assertions = []
        collect_assertions(self.root, assertions)
        return assertions

    def get_all_define_funs(self):
        def collect_define_funs(node, define_funs):
            if isinstance(node, DefineFun):
                define_funs.append(node)
            if isinstance(node, SMTNode):
                for child in node.children:
                    collect_define_funs(child, define_funs)

        define_fun_cmds = []
        collect_define_funs(self.root, define_fun_cmds)
        return define_fun_cmds

    def rewrite_assertions(self, rule, max_rules_applied):
        all_asserts = self.get_all_assertions()
        added_asserts = []
        type_ = get_type(self.root.children)

        def apply_rules_recursively(node):
            if max_rules_applied is not None and len(self.applied_rules) >= max_rules_applied:
                return node
            while rule.matches(node, all_asserts, added_asserts):
                new_node, added_asrts = rule.apply(node, all_asserts, type_)
                if new_node:
                    node = new_node
                    self.applied_rules.append(rule.name)
                    added_asserts.extend(added_asrts)
                else:
                    break

            if isinstance(node, SMTNode):
                for i, child in enumerate(node.children):
                    node.children[i] = apply_rules_recursively(child)
            return node

        for i, asrt in enumerate(all_asserts):
            asrt.children[0] = apply_rules_recursively(asrt.children[0])

        for asr in added_asserts:
            self.add_command(asr)

    def rewrite_consecutively(self, rewrite_rules, max_rules_applied=None):
        for rule in rewrite_rules:
            # Stop if we already hit the limit
            if max_rules_applied is not None and len(self.applied_rules) >= max_rules_applied:
                break
            self.rewrite_assertions(rule, max_rules_applied)
            # print("Applied Rules so far: ")
            # print(self.get_applied_rules())
            # print("New SMT Query so far:")
            # print(self)

    def get_applied_rules(self):
        return self.applied_rules

    def clear_applied_rules_list(self):
        self.applied_rules = []

    def order_end_commands(self):
        end_commands = []
        other_nodes = []

        # Separate the check-sat and exit commands from the other nodes
        for node in self.root.children:
            if isinstance(node, CheckSat) | isinstance(node, Exit):
                end_commands.append(node)
            else:
                other_nodes.append(node)

            # Rebuild the nodes list with check-sat and exit at the end
            self.root.children = other_nodes + end_commands

    def add_special_value_not_asserts_for_boundary_conditions(self):
        all_asserts = self.get_all_assertions()
        gte_asserts = [asrt.children[0] for asrt in all_asserts if isinstance(asrt.children[0], (FPGt, FPGeq))]
        lte_asserts = [asrt.children[0] for asrt in all_asserts if isinstance(asrt.children[0], (FPLt, FPLeq))]

        new_assertions = []
        for assert_arg1 in gte_asserts:
            var1, val1 = assert_arg1.children
            for assert_arg2 in lte_asserts:
                var2, val2 = assert_arg2.children
                if var1 == var2:
                    analysis_result = analyze_boundary_conditions(assert_arg1, assert_arg2)
                    if analysis_result:
                        is_not_zero, is_not_nan, is_not_infinite, is_positive, is_negative = analysis_result
                        if is_not_zero:
                            new_assertions.append(Assert(f"(not (fp.isZero {var1}))"))
                        if is_not_infinite:
                            new_assertions.append(Assert(f"(not (fp.isInfinite {var1}))"))
                        if is_not_nan:
                            new_assertions.append(Assert(f"(not (fp.isNaN {var1}))"))
                        if is_positive:
                            new_assertions.append(Assert(f"(fp.isPositive {var1})"))
                        if is_negative:
                            new_assertions.append(Assert(f"(fp.isNegative {var1})"))

        for new_asrt in new_assertions:
            self.add_command(new_asrt)

    # adds extra assertions when a constant is not NaN or Infinity or zero
    def add_special_value_not_asserts(self):

        all_asserts = self.get_all_assertions()
        eq_asserts = [asrt for asrt in all_asserts if isinstance(asrt.children[0], (Eq, FPEq))]

        # look for define-fun floating-point assignments
        all_define_funs = self.get_all_define_funs()
        pattern = (
            r'\(define-fun\s+(\w+)\s*\(\s*\)\s+.*?\s+'  # Match function name, any type (ignored)
            r'(\(fp\s+#b[01]+\s+#b[01]+\s+#b[01]+\)'  # Match (fp #bSIGN #bEXP #bMANT)
            r'|\(\s*_ (?:NaN|\+zero|-zero|\+oo|-oo) \d+ \d+\s*\)\))'  # Match special FP constants
        )

        define_fun_assignments = [
            (match.group(1), match.group(2))  # Extract (variable_name, assigned_value)
            for expr in all_define_funs
            if (match := re.match(pattern, str(expr).strip()))
        ]

        new_assertions = []

        for asrt in eq_asserts:
            eq_node = asrt.children[0]
            a, b = eq_node.children

            if isinstance(a, str) and " " not in a and isinstance(b, str):
                analysis_result = analyze_smtlib_fp(b)
                if analysis_result:
                    is_zero, is_infinity, is_nan = analysis_result

                    if not is_zero:
                        new_assertions.append(Assert(f"(not (fp.isZero {a}))"))
                    if not is_infinity:
                        new_assertions.append(Assert(f"(not (fp.isInfinite {a}))"))
                    if not is_nan:
                        new_assertions.append(Assert(f"(not (fp.isNaN {a}))"))

        for (var, val) in define_fun_assignments:
            if isinstance(val, str):
                analysis_result = analyze_smtlib_fp(val)
                if analysis_result:
                    is_zero, is_infinity, is_nan = analysis_result

                    if not is_zero:
                        new_assertions.append(Assert(f"(not (fp.isZero {var}))"))
                    if not is_infinity:
                        new_assertions.append(Assert(f"(not (fp.isInfinite {var}))"))
                    if not is_nan:
                        new_assertions.append(Assert(f"(not (fp.isNaN {var}))"))

        for new_asrt in new_assertions:
            self.add_command(new_asrt)

    # if there are spacial values +zero, -zero, NaN, -oo, and +oo formulated as (assert (fp.eq variable value)) or
    # (assert (= variable value)) replace the variable with value in all the asserts
    def replace_spacial_values(self):
        all_asserts = self.get_all_assertions()

        # Filter equality assertions (fp.eq or =)
        eq_asserts = list(filter(lambda node: isinstance(node.children[0], Eq) or isinstance(node.children[0], FPEq),
                                 all_asserts))

        map_dic = dict()
        equ_asserts = list()

        # IEEE-754 single and double precision representations of special values
        special_values_patterns = [
            r"\(_ \+zero \d+ \d+\)",  # (_ +zero 8 24) or (_ +zero 11 53)
            r"\(_ -zero \d+ \d+\)",  # (_ -zero 8 24) or (_ -zero 11 53)
            r"\(_ \+oo \d+ \d+\)",  # (_ +oo 8 24) or (_ +oo 11 53)
            r"\(_ -oo \d+ \d+\)",  # (_ -oo 8 24) or (_ -oo 11 53)
            r"\(_ NaN \d+ \d+\)",  # (_ NaN 8 24) or (_ NaN 11 53)

            # NaN in IEEE-754 bit-string format (single and double precision)
            r"\(fp #b[01] #b1{8,11} #b1[01]{22,52}\)",  # Single-precision NaN (all possible encodings)
            r"\(fp #b[01] #b1{8,11} #b0[01]*1[01]*\)",  # Double-precision NaN (all possible encodings)


            # +1.0 and -1.0 in IEEE-754 bit-string format
            r"\(fp #b1 #b01111111 #b00000000000000000000000\)",  # -1.0 in Float32
            r"\(fp #b1 #b01111111111 #b0000000000000000000000000000000000000000000000000000\)",  # -1.0 in Float64
            r"\(fp #b0 #b01111111 #b00000000000000000000000\)",  # +1.0 in Float32
            r"\(fp #b0 #b01111111111 #b0000000000000000000000000000000000000000000000000000\)",  # +1.0 in Float64

            # +zero and -zero in IEEE-754 bit-string format
            r"\(fp #b0 #b00000000 #b00000000000000000000000\)",  # +zero in Float32
            r"\(fp #b1 #b00000000 #b00000000000000000000000\)",  # -zero in Float32
            r"\(fp #b0 #b00000000000 #b00000000000000000000000000000000000000000000000000000\)",  # +zero in Float64
            r"\(fp #b1 #b00000000000 #b00000000000000000000000000000000000000000000000000000\)",  # -zero in Float64

            # +oo and -oo in IEEE-754 bit-string format
            r"\(fp #b0 #b11111111 #b00000000000000000000000\)",  # +oo in Float32
            r"\(fp #b1 #b11111111 #b00000000000000000000000\)",  # -oo in Float32
            r"\(fp #b0 #b11111111111 #b0000000000000000000000000000000000000000000000000000\)",  # +oo in Float64
            r"\(fp #b1 #b11111111111 #b0000000000000000000000000000000000000000000000000000\)"  # -oo in Float64
        ]

        # Combined regex pattern to match any of the special floating-point values
        special_values_regex = re.compile("|".join(special_values_patterns))

        for asrt in eq_asserts:
            a, b = asrt.children[0].children

            # Check if `b` is a special floating-point value or a NaN bit-string representation
            if isinstance(b, str) and special_values_regex.fullmatch(b):
                if isinstance(a, str) and " " not in a:
                    equ_asserts.append(asrt)
                    map_dic[a] = b

        # Look for `define-fun` floating-point assignments
        all_define_funs = self.get_all_define_funs()

        define_fun_pattern = re.compile(
            r'\(define-fun\s+(\w+)\s*\(\s*\)\s+.*?\s+(' + "|".join(special_values_patterns) + r')\)'
        )

        define_fun_assignments = []

        for expr in all_define_funs:
            match = define_fun_pattern.match(str(expr).strip())
            if match:
                map_dic[match.group(1)] = match.group(2)
                define_fun_assignments.append(expr)
                # self.del_command(expr)  # Delete define-fun commands containing these assignments
                # FIXME  better to uncomment this (since adds unnecessary assertions for constants later)
                #  and replace constants in define-funs correctly at line 303
        if map_dic:
            for s in all_asserts:
                self.del_command(s)

            # Filter out the equality assertions that were replaced
            new_asserts = list(filter(lambda s: s not in equ_asserts, all_asserts))

            # Replace variable occurrences with their assigned special values
            # define_fun_assignments = self.get_all_define_funs() # FIXME
            for k, v in map_dic.items():
                for i, asrt in enumerate(new_asserts):
                    pattern = rf'\b{k}\b'
                    new_expr = re.sub(pattern, v, str(asrt.children[0]))
                    new_asserts[i] = Assert(new_expr)

                #  FIXME
                # for def_fun in define_fun_assignments:
                #     name = def_fun.name
                #     params = def_fun.params
                #     return_type = def_fun.retrun_type
                #     body = def_fun.body
                #     pattern = rf'\b{k}\b'
                #     new_body = re.sub(pattern, v, str(body))
                #     self.del_command(def_fun)
                #     self.add_command(DefineFun(name, params, return_type, new_body))


            # Re-add the modified assertions
            for s in new_asserts:
                self.add_command(s)
