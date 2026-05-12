"""Minimal Mojo module exposed to Python via `mojo.importer`.

The body is intentionally trivial — the bug is about the RUNPATH baked
into the compiled .so by `mojo build`, not about the kernel itself.
"""

from std.os import abort
from std.python import PythonObject
from std.python.bindings import PythonModuleBuilder


def hello(
    mut py_self: PythonObject,
    mut args: PythonObject,
) raises -> PythonObject:
    return PythonObject("hello from mojo")


@export
def PyInit_dispatch() -> PythonObject:
    try:
        var m = PythonModuleBuilder("dispatch")
        m.def_py_function[hello]("hello")
        return m.finalize()
    except e:
        abort(String("failed to create Python module: ", e))
