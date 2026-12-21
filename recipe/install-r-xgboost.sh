#!/bin/bash
set -e

cd "${SRC_DIR}/R-package"

# The R package compiles its own native library.
if [[ ${target_platform} == linux-* && ${cuda_compiler_version:-None} != "None" ]]; then
    export XGBOOST_USE_CUDA=ON
fi

export CMAKE_BUILD_PARALLEL_LEVEL="${CMAKE_BUILD_PARALLEL_LEVEL:-${CPU_COUNT}}"
"${R}" CMD INSTALL --preclean --build . ${R_ARGS}
