#!/bin/bash
# This file is part of the FEPX software package.
# Copyright (C) 1996-2026, DPLab, ACME Lab, CNRS.
# See the COPYING file in the top-level directory.

set -euxo pipefail

# - MPI: the variant's Open MPI or MPICH, through its Fortran wrapper;
# - HDF5: the serial library (hdf5 nompi), which FEPX requires,
#   called through its C interface and found through its CMake package file
#   (both need a C compiler); the test suite is not built (it needs Python,
#   NumPy and the HDF5 tools);
# - run paths: set by conda itself (FEPX_INSTALL_RPATH=OFF);
# - the manual page: installed uncompressed (no gzip).
cmake -S src -B build ${CMAKE_ARGS:-} \
  -DMPI_Fortran_COMPILER="${PREFIX}/bin/mpifort" \
  -DFEPX_INSTALL_RPATH=OFF \
  -DFEPX_GZIP_PROGRAM=FEPX_GZIP_PROGRAM-NOTFOUND \
  -DBUILD_TESTING=OFF

cmake --build build --parallel "${CPU_COUNT:-2}"
cmake --install build
