:: This file is part of the FEPX software package.
:: Copyright (C) 1996-2026, DPLab, ACME Lab, CNRS.
:: See the COPYING file in the top-level directory.

:: The CMake build on Windows (build.sh on Linux and macOS):
:: - ifx and Ninja; MPI: Intel MPI (impi-devel), whose Fortran modules are in
::   Library\include\mpi and library in Library\lib\impi.lib (given to
::   FindMPI, which does not find them in the layout of the conda package);
:: - HDF5: the serial library (hdf5 nompi), which FEPX requires,
::   called through its C interface (its Fortran modules are another
::   compiler's), found through its CMake package file (in
::   %LIBRARY_PREFIX%); the test suite is not built;
:: - the manual page: installed uncompressed (no gzip);
:: - installed into %LIBRARY_PREFIX% (fepx.exe in Library\bin, on the PATH of
::   the environment).
cmake -G Ninja -S src -B build %CMAKE_ARGS% ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DCMAKE_INSTALL_PREFIX="%LIBRARY_PREFIX%" ^
  -DCMAKE_Fortran_COMPILER=ifx ^
  -DMPI_HOME="%LIBRARY_PREFIX%" ^
  -DMPI_Fortran_ADDITIONAL_INCLUDE_DIRS="%LIBRARY_INC%\mpi" ^
  -DMPI_Fortran_LIB_NAMES=impi ^
  -DMPI_impi_LIBRARY="%LIBRARY_LIB%\impi.lib" ^
  -DHDF5_ROOT="%LIBRARY_PREFIX%" ^
  -DFEPX_INSTALL_RPATH=OFF ^
  -DFEPX_GZIP_PROGRAM=FEPX_GZIP_PROGRAM-NOTFOUND ^
  -DBUILD_TESTING=OFF
if errorlevel 1 exit 1

cmake --build build --parallel %CPU_COUNT%
if errorlevel 1 exit 1

cmake --install build
if errorlevel 1 exit 1
