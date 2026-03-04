SCIFM0004: Lebwohl-Lasher Model of Liquid Crystals

This project aims to accelerate the Lebwohl Lasher simulation using different methods.

The LL-output-files folder contains simulations runs for all the different methods.
The scaleplotdata folder contains the generate_plots.ipynb which contains the validation and scaling plots

To run the LebwohlLasher.py file in command line run: 'python LebwohlLasher.py <ITERATIONS> <SIZE> <TEMPERATURE> <PLOTFLAG>'
To profile the code, in command line run: 'python -m cProfile LebwohlLasher.py 50 50 0.5 0 > prof.txt'


