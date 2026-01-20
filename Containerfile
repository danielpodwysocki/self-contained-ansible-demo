FROM quay.io/ansible/awx-ee@sha256:d04cffac3965ae81fa1e1f55deffbb29b0bab6b7878b5407355dd762922e0d4e AS build

USER root

COPY roles/requirements.yml /tmp/requirements.yml
COPY requirements.txt /tmp/requirements.txt

RUN pip3 install -r /tmp/requirements.txt

RUN ansible-galaxy install -r /tmp/requirements.yml
RUN ansible-galaxy collection install -r /tmp/requirements.yml

COPY installer /installer
RUN chmod 755 /installer/installer.sh

RUN curl -o /installer/packaged_files/example.html https://example.com

# Those enable us to chroot within a chroot :)
RUN dnf install -y procps-ng util-linux && \
    dnf clean all

# 1GB -something worth. Together with quay.io/ansible/awx-ee dangling layers, we get around 1.84GB space saved
RUN rm -rf /usr/local/lib/python3.11/site-packages/azure
RUN rm -rf /usr/local/lib/python3.11/site-packages/openstack
RUN rm -rf /usr/local/lib/python3.11/site-packages/msgraph # interesting...

# For those newer to OCI builds, this is known as "layer squashing"
# The above rm -rf statements still preserve the files in the FS layers, effectively not saving any space!
# This removes the layers that had the "filesystem history" in them and makes the image take up only as much as the real files we need.

FROM scratch AS installer
COPY --from=build / /

ENTRYPOINT ["/bin/bash"]
