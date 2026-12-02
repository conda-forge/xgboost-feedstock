#!/bin/bash


pushd ${SRC_DIR}/R-package

    sed -i.bak "s@\"objdump\"@\"%OBJDUMP%\"@g" inst/make-r-def.R

    ${R} CMD INSTALL --preclean --build . ${R_ARGS}

popd
