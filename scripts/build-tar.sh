#!/bin/bash


# dubious
#sudo rm -rf installer-bundle installer-oci
rm juno-installer.tar.gz || true

set -e

# --insecure-policy just trusts the build we just performed - it's ok, since it's local-only.
# ToDo: conditional on tooling. With buildah we should be able to get a sane OCI store.
# ToDo: can I force docker to use OCI store/layout?
skopeo --insecure-policy copy docker-daemon:danielpodwysocki/self-contained-ansible-demo:latest oci:installer-oci:latest
umoci unpack --rootless --image installer-oci:latest installer-bundle

tar --numeric-owner --owner 1 -czf build/demo-installer.tar.gz -C installer-bundle/ rootfs
