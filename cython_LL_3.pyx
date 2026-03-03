#LL_3 adding cython libraries cimport and maths
import numpy as np
cimport numpy as np
from libc.stdlib cimport rand, RAND_MAX
from libc.math cimport cos, sin, exp    
cimport cython
from cython.parallel import prange
# cython: boundscheck=False
# cython: wraparound=False
# cython: cdivision=True


cdef double one_energy(double[:,:] arr, int ix, int iy, int nmax) nogil:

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
cpdef double all_energy(double[:,:] arr, int nmax):

    cdef int i, j
    cdef double enall = 0.0
    cdef double summing

    for i in prange(nmax, nogil=True):
        summing = 0.0
        for j in range(nmax):
            summing += one_energy(arr, i, j, nmax)

        with gil:
            enall += summing

    return enall

#func 3
#removed due to broken order

#func 4

cpdef MC_step(double[:,:] arr, double Ts, int nmax):

    cdef double scale = 0.1 + Ts
    cdef int accept = 0
    cdef int i, j, ix, iy
    cdef double ang, en0, en1, boltz

    xran = np.random.randint(0, high=nmax, size=(nmax,nmax), dtype=np.int32)
    yran = np.random.randint(0, high=nmax, size=(nmax,nmax), dtype=np.int32)
    aran = np.random.normal(scale=scale, size=(nmax,nmax))

    cdef int[:,:] xview = xran
    cdef int[:,:] yview = yran
    cdef double[:,:] aview = aran

    for i in range(nmax):
        for j in range(nmax):

            ix = xview[i,j]
            iy = yview[i,j]
            ang = aview[i,j]

            en0 = one_energy(arr, ix, iy, nmax)
            arr[ix,iy] += ang
            en1 = one_energy(arr, ix, iy, nmax)

            if en1 <= en0:
                accept += 1
            else:
                boltz = exp(-(en1 - en0) / Ts)

                if boltz >= rand() / <double>RAND_MAX:
                    accept += 1
                else:
                    arr[ix,iy] -= ang

    return accept/(nmax*nmax)

