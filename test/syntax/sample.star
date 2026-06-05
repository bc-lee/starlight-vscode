# SYNTAX TEST "source.starlark" "Starlight Starlark grammar"

load("@rules_cc//cc:defs.bzl", "cc_binary", alias = "cc_library")
# <--- support.function.python.starlark
#     ^ string.quoted.single.python.starlark

def configure(name, deps = [], enabled = True):
# <--- storage.type.function.python.starlark
#             ^^^^ variable.parameter.python.starlark
    message = b"hello" + " world"
#              ^^^^^^^ string.quoted.single.python.starlark
#                         ^^^^^^^^ string.quoted.single.python.starlark
    values = [abs(-1), bytes("x"), fail, float("1.5"), set([name])]
#             ^^^ support.function.python.starlark
#                      ^^^^^ support.function.python.starlark
#                                  ^^^^ support.function.python.starlark
#                                        ^^^^^ support.function.python.starlark
    chooser = lambda item: item if enabled else None
#             ^^^^^^ keyword.control.flow.python.starlark
    native.cc_binary(
        name = name,
        deps = deps,
    )
    return chooser(message)
#   ^^^^^^ keyword.control.flow.python.starlark
