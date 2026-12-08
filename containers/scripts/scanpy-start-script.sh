#!/bin/bash
set -e

HOME="/home/jovyan"
export PATH="${HOME}/.pixi/envs/default/bin:${HOME}/.pixi/bin:${PATH}"

# The scanpy environment and the 'scanpy' kernel are baked into the image at
# build time (see containers/dockerfiles/scanpy.Dockerfile); nothing is
# installed when the container starts.

exec jupyter lab \
    --no-browser \
    --ip=0.0.0.0 \
    --port=8888 \
    --IdentityProvider.hashed_password='argon2:$argon2id$v=19$m=10240,t=10,p=8$v6MTLSoeu/3mJPHOmiZ1sw$pr5VMmGV7zeOd2YZWu8lgP1lSBMtVeg/Mrj2XznRPEY' \
    --IdentityProvider.token='' \
    --MappingKernelManager.kernel_info_timeout=300 \
    --allow-root
