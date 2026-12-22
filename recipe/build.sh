#!/bin/bash
set -euo pipefail

XGB_CMAKE_ARGS=(
    -DCMAKE_BUILD_TYPE=Release
    -DCMAKE_INSTALL_PREFIX="${PREFIX}"
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
)
if [[ ${cuda_compiler_version} != "None" ]]; then
    XGB_CMAKE_ARGS+=(
        -DUSE_CUDA=ON
        -DUSE_NCCL=ON
        -DBUILD_WITH_SHARED_NCCL=ON
    )
fi

cmake -S "${SRC_DIR}" -B build-target -G Ninja \
    ${CMAKE_ARGS} "${XGB_CMAKE_ARGS[@]}"
cmake --build build-target
