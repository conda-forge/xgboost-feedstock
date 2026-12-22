#!/bin/bash
set -e

cd "${SRC_DIR}/python-package"

# Conda provides NCCL through libxgboost.
"${PYTHON}" "${SRC_DIR}/ops/script/pypi_variants.py" --use-suffix=na --require-nccl-dep=na
"${PYTHON}" -m pip install . -vvv --no-build-isolation --no-deps \
    --config-settings=wheel.platlib=false \
    --config-settings=wheel.cmake=false
