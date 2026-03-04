import LebwohlLasher as ll
import numpy as np

def test_initdat ():
    lattice = ll.initdat(7)

    assert lattice.shape == (7,7)
    assert np.all(lattice >= 0)
    assert np.all(lattice <= 2*np.pi)

def test_one_energy():
    lattice = np.zeros((3,3))
    E = ll.one_energy(lattice, 1,1,3)

    assert np.isfinite(E)

def test_all_energy():
    lattice = np.random.rand(4,4)

    Energy_1 = ll.all_energy(lattice, 4)
    Energy_2 = ll.all_energy(lattice,4)

    assert np.isfinite(Energy_1)
    assert Energy_1 == Energy_2

def test_order():
    lattice = np.random.rand(5,5)
    S = ll.get_order(lattice,5)

    assert 0 <= S <= 1

def test_MC_step():
    lattice = np.random.rand(5,5)
    r = ll.MC_step(lattice,0.5,5)

    assert 0 <= r <= 1