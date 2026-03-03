from setuptools import setup, Extension
from Cython.Build import cythonize
import numpy as np
import os

os.environ["CC"] = "/usr/local/opt/llvm/bin/clang"
os.environ["CXX"] = "/usr/local/opt/llvm/bin/clang++"

ext_modules = [
    Extension(
        "cython_LL_3",
        ["cython_LL_3.pyx"],
        extra_compile_args=["-fopenmp"],
        extra_link_args=["-fopenmp"],
        include_dirs=[np.get_include()],
        library_dirs=["/usr/local/opt/libomp/lib"],
    )
]

setup(
    ext_modules=cythonize(ext_modules),
)