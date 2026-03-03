import cython_LL_3
import LebwohlLasher
import os


ITERATIONS = 1000
SIZE = 20
TEMPERATURE = 0.5
PLOTFLAG = 0


LebwohlLasher.all_energy = cython_LL_3.all_energy



LebwohlLasher.main("cython_LL_3",ITERATIONS,SIZE,TEMPERATURE,PLOTFLAG)

print(os.environ.get("OMP_NUM_THREADS"))