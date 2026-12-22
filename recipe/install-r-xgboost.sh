#!/bin/bash
set -e

cd "${SRC_DIR}/R-package"

# The R package compiles its own native library.
if [[ ${target_platform} == linux-* && ${cuda_compiler_version:-None} != "None" ]]; then
    export XGBOOST_USE_CUDA=ON

    # Share the cache across R versions in this job, outside the cleaned build tree.
    export CCACHE_DIR="${SRC_DIR}/.ccache"
    export CMAKE_CXX_COMPILER_LAUNCHER=ccache
    export CMAKE_CUDA_COMPILER_LAUNCHER=ccache
    ccache --zero-stats
    trap 'ccache --show-stats' EXIT
fi

export CMAKE_BUILD_PARALLEL_LEVEL="${CMAKE_BUILD_PARALLEL_LEVEL:-${CPU_COUNT}}"
"${R}" CMD INSTALL --preclean --build . ${R_ARGS}
