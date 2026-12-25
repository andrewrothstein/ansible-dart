#!/usr/bin/env sh
set -e
MIRROR=https://storage.googleapis.com/dart-archive/channels

# https://storage.googleapis.com/dart-archive/channels/stable/release/2.9.1/sdk/dartsdk-linux-x64-release.zip.sha256sum

dl()
{
    local ver=$1
    local channel=$2
    local os=$3
    local arch=$4
    local optional=${5:-}
    local platform="${os}-${arch}"
    local url=$MIRROR/$channel/release/$ver/sdk/dartsdk-${platform}-release.zip.sha256sum
    local code
    code=$(curl -sSL --proto '=https' --tlsv1.2 -o /dev/null -w '%{http_code}' "$url")
    if [ "$code" = 404 ] && [ -n "$optional" ]
    then
        # optional platform not published for this version (e.g. ia32 since 3.8)
        echo "skipping $platform for $ver: not published" >&2
        return 0
    fi
    if [ "$code" != 200 ]
    then
        echo "missing checksum file $url (HTTP $code)" >&2
        exit 1
    fi
    local sum
    sum=$(curl -fsSL --proto '=https' --tlsv1.2 "$url" | awk '{print $1}')
    if ! printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$'
    then
        echo "bad or missing checksum from $url: '$sum'" >&2
        exit 1
    fi
    printf "      # %s\n" "$url"
    printf "      %s: sha256:%s\n" "$platform" "$sum"
}

dl_ver() {
    local ver=$1
    local channel=stable
    printf "  '%s':\n" "$ver"
    printf "    %s:\n" "$channel"
    dl "$ver" "$channel" macos x64
    dl "$ver" "$channel" macos arm64
    dl "$ver" "$channel" linux x64
    dl "$ver" "$channel" linux ia32 optional
    dl "$ver" "$channel" linux arm
    dl "$ver" "$channel" linux arm64
    dl "$ver" "$channel" linux riscv64 optional
    dl "$ver" "$channel" windows ia32 optional
    dl "$ver" "$channel" windows x64
}

for v in "${@:-3.14.5}"; do
    dl_ver "$v"
done
