from setuptools import setup, Extension
from Cython.Build import cythonize
import numpy as np

ext_modules = [
    Extension(
        "cython_LL_3",
        ["cython_LL_3.pyx"],
        extra_compile_args=["-Xpreprocessor", "-fopenmp"],
        extra_link_args=["-lomp"],
        include_dirs=[np.get_include()],
    )
]

setup(
    ext_modules=cythonize(ext_modules),
)