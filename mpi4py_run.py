from mpi4py import MPI
import numpy as np
import LebwohlLasher   
import time
import sys

comm = MPI.COMM_WORLD
id = comm.Get_rank() #rank for this task
p = comm.Get_size() #number of processes

nmax = int(sys.argv[1])
STEPS = int(sys.argv[2])
T = float(sys.argv[3])

np.random.seed(id)
arr = np.random.uniform(0, 2*np.pi, (nmax, nmax))

comm.Barrier()
start = time.time()
for _ in range(STEPS):
    LebwohlLasher.MC_step(arr, T, nmax)

order = LebwohlLasher.get_order(arr, nmax)
comm.Barrier()
end=time.time()

runtime = end - start

order_total = comm.reduce(order, op=MPI.SUM, root=0)

if id == 0:
    mean_order = order_total / p
    print(f"Size: {nmax}, Steps: {STEPS}, T*: {T:.3f}, "f"Order: {mean_order:.3f}, "f"Time: {runtime:.6f} s, "f"MPI cores: {p}")