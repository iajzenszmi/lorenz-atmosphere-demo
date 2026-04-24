FC      = gfortran
FFLAGS  = -O2 -Wall -Wextra -std=f2008
TARGET  = lorenz_atmos_demo
SRC     = lorenz_atmos_demo.f90

all:
	$(FC) $(FFLAGS) $(SRC) -o $(TARGET)

run: all
	./$(TARGET)

clean:
	rm -f $(TARGET) *.o *.mod lorenz_output.csv
