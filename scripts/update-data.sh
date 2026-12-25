#!/bin/sh
# Writes the data of a release of libphonenumber into the packages of src/.
# Only a change of version needs it. Read the difference with git afterwards.
#
#   scripts/update-data.sh 9.0.46
#
# It downloads the release and a new Pharo image. To use a Pharo of yours, give
# the command that runs its image. The script does not save this image.
#
#   PHARO="/path/to/pharo /path/to/Pharo.image" scripts/update-data.sh 9.0.46
set -eu

version=${1:?"usage: $0 <version of libphonenumber, such as 9.0.46>"}
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

curl --fail --silent --show-error --location --retry 8 --output "$work/release.tar.gz" \
	"https://github.com/google/libphonenumber/archive/refs/tags/v$version.tar.gz"
mkdir "$work/release"
tar -xzf "$work/release.tar.gz" -C "$work/release" --strip-components 1

if [ -z "${PHARO:-}" ]; then
	mkdir "$work/pharo"
	(cd "$work/pharo" && curl --fail --silent --show-error --location --retry 8 https://get.pharo.org/64/140+vm | bash)
	PHARO="$work/pharo/pharo $work/pharo/Pharo.image"
fi

# PHARO is a command with its argument: it is split on purpose.
# shellcheck disable=SC2086
$PHARO eval "
Metacello new
	baseline: 'PhoneNumbers';
	repository: 'tonel://$root/src';
	load: #( 'Generator' 'Tests' ).
(self class environment at: #PhoneDataGenerator)
	updateFrom: '$work/release/resources' asFileReference
	version: '$version'
	into: '$root/src' asFileReference.
'The data of libphonenumber $version is in src/'"
cp "$work/release/LICENSE" "$root/LICENSE-libphonenumber"
