#!/bin/bash
set -e

export PATH="${PATH}:/usr/local/bin"
CHROOT_DIR=".ansible-fsroot"

trap 'cleanup' EXIT ERR INT TERM

export LC_ALL=C.utf8

cleanup() {
    for mnt in "${CHROOT_DIR}/dev" "${CHROOT_DIR}/proc"; do
        if mountpoint -q "$mnt"; then
            umount -l -f "$mnt" || true
        fi
    done
}

pre_flight_asserts(){
	if [[ "$(id -u)" != "0" ]]
	then
		echo "This installer must be ran as root!"
		exit 1
	fi
}


extract_installer() {
    mkdir -p "${CHROOT_DIR}"
    ARCHIVE_LINE=$(awk '/^__TAR_PAYLOAD_BELOW__$/ {print NR + 1; exit}' "$0")
    tail -n +"${ARCHIVE_LINE}" "$0" | tar --no-same-owner -xf - -C "${CHROOT_DIR}"
}

# virtual filesystems that act as an interface between the real host get mounted into our chroot here
# This is also how we "escape" out the chroot, through /proc/1/root, which lets the Ansible chroot plugin see the real machine we're running on.
setup_mounts() {
    # bind mounting twice would kill any PTYs, breaking basic terminal functionality (eg. can't sudo)
    # That would force you to reboot the machine where you had ran this script.
    if ! mountpoint -q "${CHROOT_DIR}/dev"; then
        mount --bind /dev/ "${CHROOT_DIR}/dev/"
    fi
    if ! mountpoint -q "${CHROOT_DIR}/proc"; then
        mount -t proc /proc "${CHROOT_DIR}/proc"
    fi
}


pre_flight_asserts
extract_installer
setup_mounts

# chroot tricks the process into seeing all libraries and executables from within the image build we performed.
# This means we do not rely on the dependencies the user provides, but rather have full control
chroot "${CHROOT_DIR}" /installer/installer.sh

cleanup
exit 0

