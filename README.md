# SysML-v2-PicarX

## Development environment

This repository uses [Pixi](https://pixi.sh/) to provide a consistent,
cross-platform project environment. Supported platforms include Linux x86_64,
Linux ARM64, macOS x86_64, macOS ARM64, and Windows x86_64.

The environment includes Python 3.10 or newer, JupyterLab, and the
[OpenSysML Python client](https://opensysml.org/clients/python).

Install Pixi, then initialize the environment from the repository root:

```sh
pixi install
```

Use the OpenSysML client from the managed environment with:

```sh
pixi run python
```

Launch JupyterLab with:

```sh
pixi run jupyter
```

Run the included project tasks with:

```sh
pixi run check
pixi run list-models
```

The dependency lockfile (`pixi.lock`) is committed so collaborators resolve
the same package set. Add future dependencies with `pixi add <package>` and
commit the resulting changes to `pixi.toml` and `pixi.lock`.
