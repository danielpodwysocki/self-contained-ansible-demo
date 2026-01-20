#!/bin/bash

# Todo:
TOOL="docker"
TOOL_ARGS=()

export BUILDAH_STARTED_IN_USERNS=""
export BUILDAH_ISOLATION=chroot

detect_tool(){
	for tool in "buildah docker"
	do
		echo $tool
	    #if which buildah
	    #then
	    #	TOOL="buildah"
	    #fi
	done
	
}

TOOL_ARGS+=("--load")


# ToDo: param the image in the Makefile
"${TOOL}"  build ${TOOL_ARGS[@]} -t danielpodwysocki/self-contained-ansible-demo . -f Containerfile
