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

#func 3

def get_order(double[:,:] arr, int nmax):

    cdef int a, b, i, j
    cdef double[:,:,:] lab
    cdef double Qab[3][3]
    cdef double delta[3][3]
    cdef double norm = 2.0 * nmax * nmax

    lab = np.vstack((np.cos(arr),np.sin(arr),np.zeros_like(arr))).reshape(3,nmax,nmax)
    for a in range(3):
        for b in range(3):
            for i in range(nmax):
                for j in range(nmax):
                    Qab[a][b] += 3*lab[a,i,j]*lab[b,i,j] - delta[a][b]

    eigenvalues,eigenvectors = np.linalg.eig(Qab)
    return eigenvalues.max()