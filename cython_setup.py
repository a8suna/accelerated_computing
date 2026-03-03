from setuptools import setup
from Cython.Build import cythonize
import numpy as np

setup (name = 'cython_LL_2', ext_modules=cythonize('cython_LL_2.pyx'))
