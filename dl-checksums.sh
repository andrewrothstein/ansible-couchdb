#!/usr/bin/env bash
# Prints couchdb_checksums entries for the given versions (default: the pinned one).
# Each hash is computed from the downloaded source tarball and must match the
# .sha256 file Apache publishes next to it.
set -euo pipefail
readonly MIRROR=https://archive.apache.org/dist/couchdb/source
readonly CURL=(curl -fsSL --proto '=https' --tlsv1.2 --retry 3)

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

dl_ver() {
    local -r ver=$1
    local -r tgz="apache-couchdb-${ver}.tar.gz"
    local -r url="${MIRROR}/${ver}/${tgz}"
    local published computed sums sums_url
    "${CURL[@]}" -o "${tmp}/${tgz}" "$url"
    computed=$(sha256sum "${tmp}/${tgz}" | awk '{print $1}')
    # 3.5.0 publishes its checksum as apache-couchdb-3.5.0.gz.sha256
    sums=''
    for sums_url in "${url}.sha256" "${MIRROR}/${ver}/apache-couchdb-${ver}.gz.sha256"; do
        if sums=$("${CURL[@]}" "$sums_url" 2>/dev/null); then
            break
        fi
    done
    if [[ -z $sums ]]; then
        echo "no published sha256 found for ${url}" >&2
        exit 1
    fi
    # the published file is either "<hash>  <file>" or "SHA256 (<file>) = <hash>"
    published=$(printf '%s\n' "$sums" | grep -Eio '\b[0-9a-f]{64}\b' | head -n 1 | tr 'A-F' 'a-f')
    rm -f "${tmp}/${tgz}"
    if [[ ! $computed =~ ^[0-9a-f]{64}$ ]]; then
        echo "bad sha256 computed for ${url}" >&2
        exit 1
    fi
    if [[ $computed != "$published" ]]; then
        echo "sha256 mismatch for ${url}: computed ${computed}, published ${published}" >&2
        exit 1
    fi
    printf "  # %s\n" "$sums_url"
    printf "  '%s': sha256:%s\n" "$ver" "$computed"
}

if [[ $# -eq 0 ]]; then
    set -- "$(awk -F"'" '/^couchdb_ver:/ {print $2}' "$(dirname "$0")/defaults/main.yml")"
fi
for ver in "$@"; do
    dl_ver "$ver"
done
