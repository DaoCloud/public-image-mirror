#!/usr/bin/env bash

# Formats a list file in place with https://github.com/OpenCIDN/matchlist
# It runs with the first of docker, podman and go that works, or else with the
# binary from the release.
#
# Mirrors to download from, which fall back to the origin if they fail. Set them
# to use others, or to an empty value to use none:
#   IMAGE_MIRROR  prefix for the image
#   FILES_MIRROR  prefix for the binary and Go modules
IMAGE_MIRROR="${IMAGE_MIRROR-m.daocloud.io}"
FILES_MIRROR="${FILES_MIRROR-https://files.m.daocloud.io}"

# Keep the version in sync with .github/workflows/verify-pr.yml
VERSION=v0.0.2
IMAGE="ghcr.io/opencidn/matchlist/format:${VERSION}"
BINARY="github.com/OpenCIDN/matchlist/releases/download/${VERSION}/format_linux"

set -o errexit -o nounset -o pipefail

# Prints the image to run with the given docker or podman, pulled if needed.
function pull() {
    local image
    for image in ${IMAGE_MIRROR:+"${IMAGE_MIRROR%/}/${IMAGE}"} "${IMAGE}"; do
        if "$1" image inspect "${image}" >/dev/null 2>&1 || "$1" pull "${image}" >&2; then
            echo "${image}"
            return
        fi
    done
    return 1
}

function fetch() {
    if command -v curl >/dev/null; then
        curl -fsSL --connect-timeout 10 -o "$1" "$2"
    else
        wget -q --connect-timeout=10 -O "$1" "$2"
    fi
}

function download() {
    local arch
    case "$(uname -m)" in
    x86_64 | amd64) arch=amd64 ;;
    aarch64 | arm64) arch=arm64 ;;
    esac
    if [[ "$(uname -s)" != Linux || -z "${arch:-}" ]]; then
        echo "No binary for $(uname -s)/$(uname -m), please install docker, podman or go" >&2
        return 1
    fi

    if [[ -z "${FILES_MIRROR}" ]] || ! fetch "$1" "${FILES_MIRROR%/}/${BINARY}_${arch}"; then
        fetch "$1" "https://${BINARY}_${arch}"
    fi
    chmod +x "$1"
}

file=$1
prune=true
# blocks.txt records a reason on each line, so keep every entry there even when
# a wildcard covers it.
if [[ "$(basename "${file}")" == blocks.txt ]]; then
    prune=false
fi

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT

if docker info >/dev/null 2>&1; then
    image="$(pull docker)"
    format=(docker run --rm -i "${image}")
elif podman info >/dev/null 2>&1; then
    image="$(pull podman)"
    format=(podman run --rm -i "${image}")
elif command -v go >/dev/null; then
    if [[ -n "${FILES_MIRROR}" ]]; then
        # With "|" any error of the mirror falls back to the user's own setting.
        GOPROXY="${FILES_MIRROR%/}/proxy.golang.org|$(go env GOPROXY)"
        export GOPROXY
    fi
    format=(go run "github.com/OpenCIDN/matchlist/cmd/format@${VERSION}")
else
    download "${tmp}/format"
    format=("${tmp}/format")
fi

# The file is only written if the format succeeds.
"${format[@]}" "-prune=${prune}" <"${file}" >"${tmp}/out"
cat "${tmp}/out" >"${file}"
