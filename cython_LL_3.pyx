#LL_3 adding cython libraries cimport and maths
import numpy as np
cimport numpy as np
from libc.math cimport cos, sin, exp
cimport cython

def one_energy(double[:,:] arr, int ix, int iy, int nmax):

    cdef double en = 0.0
    cdef int ixp = (ix+1) % nmax
    cdef int ixm = (ix-1) % nmax
    cdef int iyp = (iy+1) % nmax
    cdef int iym = (iy-1) % nmax
    cdef double ang

    ang = arr[ix,iy] - arr[ixp,iy]
    en += 0.5 * (1.0 - 3.0 * cos(ang) * cos(ang))

    ang = arr[ix,iy] - arr[ixm,iy]
    en += 0.5 * (1.0 - 3.0 * cos(ang) * cos(ang))

    ang = arr[ix,iy] - arr[ix,iyp]
    en += 0.5 * (1.0 - 3.0 * cos(ang) * cos(ang))

    ang = arr[ix,iy] - arr[ix,iym]
    en += 0.5 * (1.0 - 3.0 * cos(ang) * cos(ang))

    return en

# func 2

def all_energy(double[:,:] arr, int nmax):

    cdef double enall = 0.0
    cdef int i, j

    for i in range(nmax):
        for j in range(nmax):
            enall += one_energy(arr, i, j, nmax)

    return enall