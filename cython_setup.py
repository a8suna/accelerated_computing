from setuptools import setup
from Cython.Build import cythonize
import numpy as np

setup (name = 'cython_LL_3', ext_modules=cythonize('cython_LL_3.pyx'), include_dirs=[np.get_include()])
