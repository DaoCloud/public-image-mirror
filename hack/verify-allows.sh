#!/usr/bin/env bash

file=$1

image=$2

function check_allows() {
    local file=$1
    local image=$2
    if [[ "${image}" == *":" ]]; then
        return 1
    fi
    # The list has no digests, so match the name before "@".
    image="${image%@*}"
    # docker.io/<name> is short for docker.io/library/<name>.
    if [[ "${image}" == "docker.io/"* && "${image#docker.io/}" != *"/"* ]]; then
        image="docker.io/library/${image#docker.io/}"
    fi
    # Each line is an entry, optionally followed by a "# ..." comment.
    while read -r line _; do
        if [[ "${line}" == *"**" ]]; then
            if [[ "${image}" == "${line%\*\*}"* ]]; then
                return 0
            fi
        elif [[ "${line}" == *"*" ]]; then
            if [[ "${image}" == "${line%\*}"* ]]; then
                if [[ "${image#"${line%\*}"}" != *"/"* ]]; then
                    return 0
                fi
            fi
        elif [[ "${line}" == "${image%\:*}" ]]; then
            return 0
        fi
    done <"${file}"

    return 1
}

check_allows "${file}" "${image}"
