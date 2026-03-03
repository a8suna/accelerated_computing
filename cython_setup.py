from setuptools import setup, Extension
from Cython.Build import cythonize
import numpy as np
import sys

compile_args = []
link_args = []

if sys.platform == "darwin":
    compile_args += ["-Xpreprocessor", "-fopenmp"]
    link_args += ["-lomp"]

ext_modules = [
    Extension(
        "cython_LL_3",
        ["cython_LL_3.pyx"],
        extra_compile_args=compile_args,
        extra_link_args=link_args,
    )
]

setup(
    ext_modules=cythonize(ext_modules),
    include_dirs=[np.get_include()],
)