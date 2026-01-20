#!/bin/bash
# Packages the demonstration installer up

skopeo --insecure-policy copy docker-daemon:danielpodwysocki/self-contained-ansible-demo:latest oci:build/installer-oci:latest
umoci unpack --keep-dirlinks --rootless  --uid-map=0:$(id -u):1 --gid-map=0:$(id -g):1 --image build/installer-oci:latest build/installer-bundle
rm -f build/installer-bundle/rootfs/etc/*shadow*

# Create self-extracting archive
cat scripts/run-installer.sh > build/self-contained-ansible-demo
echo '__TAR_PAYLOAD_BELOW__' >> build/self-contained-ansible-demo
tar -cf - -C build/installer-bundle/rootfs . >> build/self-contained-ansible-demo
chmod +x build/self-contained-ansible-demo
