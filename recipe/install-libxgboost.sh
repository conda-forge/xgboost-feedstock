#!/bin/bash
set -eu

cmake --install build-target

# The bundled dmlc-core also registers install rules.
if [[ ${target_platform} == win-* ]]; then
    install_prefix="${LIBRARY_PREFIX}/mingw-w64"
    rm -f "${install_prefix}/lib/dmlc.lib"
else
    install_prefix="${PREFIX}"
    rm -f "${install_prefix}/lib/libdmlc.a"
fi
rm -rf "${install_prefix}/include/dmlc" "${install_prefix}/lib/cmake/dmlc"
