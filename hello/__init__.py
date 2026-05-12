"""Triggers `mojo.importer` to compile dispatch.mojo to a cached .so."""
import mojo.importer  # noqa: F401  — registers the import hook
from hello import dispatch  # noqa: F401  — first import compiles + caches
