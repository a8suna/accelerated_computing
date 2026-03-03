import cython_LL_2
import LebwohlLasher

ITERATIONS = 1000
SIZE = 20
TEMPERATURE = 0.5
PLOTFLAG = 0

LebwohlLasher.one_energy = cython_LL_2.one_energy
LebwohlLasher.all_energy = cython_LL_2.all_energy
LebwohlLasher.get_order = cython_LL_2.get_order
LebwohlLasher.MC_step = cython_LL_2.MC_step

LebwohlLasher.main("cython_LL_2",ITERATIONS,SIZE,TEMPERATURE,PLOTFLAG)