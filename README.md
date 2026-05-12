# `mojo.importer` bakes absolute RUNPATH into cached `.so`

Tested with `mojo-compiler==1.0.0b1` on linux-64.

The cached `.so` at `__mojocache__/dispatch.hash-XXX.so` has an absolute
`RUNPATH` pointing to the build-time env's `modular/lib/`. If that env
is later removed or recreated under a different path (any multi-env
pixi workflow does this), the dynamic loader fails with:

```
ImportError: libKGENCompilerRTShared.so: cannot open shared object file: No such file or directory
```

with no hint that the cache is stale.

## Repro

```bash
# 1. Compile in 'extra' env → RUNPATH baked to .pixi/envs/extra/...
pixi run -e extra python main.py
readelf -d hello/__mojocache__/*.so | grep RUNPATH

# 2. Routine clean reinstall — only the default env comes back.
rm -rf .pixi && pixi install

# 3. Use the cache from default env. RUNPATH points to nonexistent
#    .pixi/envs/extra/.../modular/lib → ImportError.
pixi run python main.py
```

## Suggested fix

Emit `$ORIGIN`-relative RUNPATH (standard `auditwheel`/`patchelf` pattern
used by every manylinux wheel), or resolve `modular/lib` at `dlopen` time
via the importing Python's `sys.prefix`.
