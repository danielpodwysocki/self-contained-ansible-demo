.aHONY: build-ee build-tar

build-ee:
# I wrap it to accomodate both buildah users (me) and most of the planet (docker)
	scripts/build-oci.sh

build-tar: build-ee
	scripts/build-tar.sh

build/self-contained-ansible-demo: build-ee
	scripts/build-shell-archive.sh

lint-scripts:
	shellcheck scripts/*

clean-build-dir:
	rm -rf build/*
