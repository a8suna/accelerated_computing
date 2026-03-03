import cython_LL_3
import LebwohlLasher
import sys

ITERATIONS = int(sys.argv[1])
SIZE = int(sys.argv[2])
TEMPERATURE = float(sys.argv[3])
PLOTFLAG = int(sys.argv[4])

LebwohlLasher.one_energy = cython_LL_3.one_energy
LebwohlLasher.all_energy = cython_LL_3.all_energy
LebwohlLasher.MC_step = cython_LL_3.MC_step


LebwohlLasher.main("cython_LL_3",ITERATIONS,SIZE,TEMPERATURE,PLOTFLAG)