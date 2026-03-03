import cython_LL_3
import LebwohlLasher

ITERATIONS = 1000
SIZE = 20
TEMPERATURE = 0.5
PLOTFLAG = 0

LebwohlLasher.one_energy = cython_LL_3.one_energy
LebwohlLasher.all_energy = cython_LL_3.all_energy
LebwohlLasher.get_order = cython_LL_3.get_order

LebwohlLasher.main("cython_LL_3",ITERATIONS,SIZE,TEMPERATURE,PLOTFLAG)