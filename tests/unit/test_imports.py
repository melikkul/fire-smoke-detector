import importlib

_SUBPACKAGES = [
    "fire_smoke",
    "fire_smoke.data",
    "fire_smoke.models",
    "fire_smoke.training",
    "fire_smoke.inference",
    "fire_smoke.api",
    "fire_smoke.alerts",
    "fire_smoke.utils",
]


def test_all_subpackages_importable() -> None:
    for name in _SUBPACKAGES:
        importlib.import_module(name)
