#!/usr/bin/env bash

function check_match() {
    local image=$1
    local lines=$2
    for line in ${lines}; do
        if [[ "${line}" == *"/**" ]]; then
            if [[ "${image}" == "${line%\*\*}"* ]]; then
                return
            fi
        elif [[ "${line}" == *"/*" ]]; then
            if [[ "${image}" == "${line%\*}"* ]]; then
                if [[ "${image#"${line%\*}"}" != *"/"* ]]; then
                    return
                fi
            fi
        fi
    done

    echo "${image}"
}

function check_match_more() {
    local image=$1
    local lines=$2
    for line in ${lines}; do
        if [[ "${line}" == *"/**" ]]; then
            if [[ "${image}" == "${line%\*\*}"* ]]; then
                return
            fi
        fi
    done

    echo "${image}"
}

function format() {
    local file=$1
    # Drop comment lines and trailing comments before matching.
    local lines="$(grep -v '^#' "${file}" | sed 's/[[:space:]]*#.*//')"
    for line in ${lines}; do
        if [[ "${line}" != *"*" ]]; then
            check_match  "${line}" "${lines}"
        fi
    done

    for line in ${lines}; do
        if [[ "${line}" == *"/**" ]]; then
            echo "${line}"
        elif [[ "${line}" == *"/*" ]]; then
            check_match_more  "${line}" "${lines}"
        fi
    done
}

export LC_ALL=C
file=$1

# blocks.txt records a reason on each line, so keep every entry there even when
# a wildcard covers it.
{
    format "${file}"
    if [[ "$(basename "${file}")" == blocks.txt* ]]; then
        grep -v '^#' "${file}" | awk '{ print $1 }'
    fi
} |
    sort -u |
    grep -v '^$' >$1.tmp
# Restore comments. A trailing comment stays on its entry, and a comment line
# "# <entry> # <reason>" stays at the place of <entry>.
# A bare duplicate does not drop the comment of an existing entry.
{
    awk 'NR == FNR { if ($0 !~ /^#/ && (NF > 1 || !($1 in line))) line[$1] = $0; next } { print $1 "\t" line[$1] }' "${file}" $1.tmp
    grep '^#' "${file}" | awk '{ print $2 "\t" $0 }'
} | sort -s -t "$(printf '\t')" -k1,1 | cut -f2- >$1.merged && mv $1.merged $1.tmp
mv $1.tmp $1
