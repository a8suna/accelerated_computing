from setuptools import setup
from Cython.Build import cythonize
import numpy as np

setup (name = 'cython_LL_1', ext_modules=cythonize('cython_LL_1.pyx'))
