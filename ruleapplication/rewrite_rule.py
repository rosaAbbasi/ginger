class RewriteRule:

    def __init__(self, name, match_function, apply_function):
        self.name = name
        self.match_function = match_function
        self.apply_function = apply_function

    def matches(self, node, all_asserts, added_asserts=[]):
        return self.match_function(node, all_asserts, added_asserts)

    def apply(self, node, all_asserts, type_):
        new_node, added_asserts = self.apply_function(node, all_asserts, type_)
        if added_asserts is None:
            added_asserts = []
        return new_node, added_asserts
