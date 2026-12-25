#!/usr/bin/env bash
# Writes what the Java library answers, for the tests of PhoneNumbers-Comparison.
#
#   comparison/references.sh <folder> [<seed> [<number of random texts>]]
#
# It needs Java 17 or later. The library comes from Maven Central, at the
# versions that jars.sha256 names. The files are made in <folder>, and the
# library is kept in <folder>/java.
set -euo pipefail

folder=${1:?"usage: $0 <folder> [<seed> [<number of random texts>]]"}
seed=${2:-105}
count=${3:-200000}
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$folder/java/jars"
folder=$(cd "$folder" && pwd)

# Maven Central sometimes refuses a request for a while: curl waits longer each time.
while read -r _ jar; do
	name=${jar%.jar}
	artifact=${name%-*}
	[ -f "$folder/java/jars/$jar" ] || curl --fail --silent --show-error --location --retry 8 \
		--output "$folder/java/jars/$jar" \
		"https://repo1.maven.org/maven2/com/googlecode/libphonenumber/$artifact/${name##*-}/$jar"
done < "$here/jars.sha256"
(cd "$folder/java/jars" && shasum -a 256 --check --quiet "$here/jars.sha256")

rm -rf "$folder/java/classes"
mkdir "$folder/java/classes"
cp -R "$here/java/META-INF" "$folder/java/classes"
javac -Xlint:all -cp "$folder/java/jars/*" -d "$folder/java/classes" "$here"/java/*.java
java -Djava.locale.providers=SPI,CLDR -cp "$folder/java/classes:$folder/java/jars/*" \
	Reference "$folder" "$seed" "$count"
