#!/bin/sh
# Put the files that images.lock names into images/, each with its SHA-256, or fail.
#
# The website has them already unless the lock is new, so they are taken from there first. That works also
# when the packages' server is down, and after the day on which the installer expires, when nobody
# can build it any more. Otherwise a container builds them from the packages, kernel and loader that the
# locks in Slopinux/slopinux name. The images come out the same everywhere, so another SHA-256 means that
# something else was built than what was tested.
#
# usage: images.sh          needs curl and, to build, Docker
#        images.sh build    builds even if the website has them
set -eu
cd "$(dirname "$0")/.."
site=https://slopinux.github.io/download
sums=$(grep -E '^[0-9a-f]{64}  [a-z.-]+$' images.lock)
commit=$(sed -nE 's/^commit ([0-9a-f]{40})$/\1/p' images.lock)
[ -n "$sums" ] && [ -n "$commit" ] || { echo "images.sh: images.lock has no commit or no files" >&2; exit 1; }
# The container and the package snapshot of the CI of Slopinux/slopinux. The locks name the versions of the tools.
container=archlinux:base-20261129.0.632636
snapshot=2026/12/05

right() { (cd images && echo "$sums" | sha256sum --check --strict --quiet) 2>/dev/null; }

rm -rf images
mkdir images
if [ "${1:-}" != build ]; then
    echo "$sums" | while read -r _ name; do
        curl --fail --silent --location --proto '=https' --output "images/$name" "$site/$name" || true
    done
    if right; then
        echo "images.sh: the website has these files already"
        exit
    fi
    rm -f images/*
fi

echo "images.sh: building the images of $commit"
docker run --rm --interactive --volume "$PWD/images:/out" --env "COMMIT=$commit" --env "SNAPSHOT=$snapshot" \
    --env "OWNER=$(id -u):$(id -g)" "$container" bash -euo pipefail <<'BUILD'
echo "Server = https://archive.archlinux.org/repos/$SNAPSHOT/\$repo/os/\$arch" >/etc/pacman.d/mirrorlist
pacman-key --init
# The archive is slow at times, so try again after a pause. -uu also goes back to older packages.
install() {
    for pause in 15 30 60 120 0; do
        pacman "$@" --noconfirm --needed && return
        sleep "$pause"
    done
    return 1
}
install -Syy archlinux-keyring
install -Suu gcc binutils make python git curl diffutils e2fsprogs fakeroot clang lld dosfstools mtools libisoburn
useradd --create-home slop  # spam refuses to work for root
cd /home/slop
runuser --user slop -- bash -euo pipefail <<'SLOP'
git init --quiet slopinux
cd slopinux
git fetch --quiet --depth 1 https://github.com/Slopinux/slopinux.git "$COMMIT"
git checkout --quiet --detach FETCH_HEAD
git submodule update --quiet --init --depth 1 -- slopboot
for pause in 30 60 0; do  # the server of the packages does not always answer
    make -j"$(nproc)" SPAM_REPO=https://spam.piwo.ovh/core SPAM_CA=/etc/ssl/certs/ca-certificates.crt \
        SPAM_METADATA=packages/medium.tar locked-images && exit
    sleep "$pause"
done
exit 1
SLOP
cp slopinux/build/locked/slopinux*.iso* /out/
chown "$OWNER" /out/*
BUILD
right || {
    echo "images.sh: the build did not give the files of images.lock:" >&2
    (cd images && sha256sum -- *) >&2
    exit 1
}
echo "images.sh: built, and all SHA-256 are those of images.lock"
