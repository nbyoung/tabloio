#!/bin/sh
# draw.sh: draws the fixtures and the golden files of design 5b01.
#
#   sh draw.sh <tablo> <tabloio> <corpus build> <new directory>
#
# <tablo> and <tabloio> are binaries: tablo at 990965c, or a later main that
# reads 0.5.0, and tabloio as the design builds it. <corpus build> is the
# umbrella's corpus/build at 92d8eee. The output mirrors the repository:
# render/<view>/<name>.json and its goldens, which go to
# internal/render/testdata/<view>/, and brief/<name>.json and .txt, which
# go to brief/testdata/. Each fixture is tablo's envelope, drawn from the
# project directory as every fixture of the renderers is.
set -eu
tablo=$1 tabloio=$2 corpus=$3 out=$4
test ! -e "$out"
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$out/render/gates" "$out/render/queue" "$out/brief" "$out/project"
export GIT_AUTHOR_EMAIL=nbyoung@nbyoung.com GIT_COMMITTER_EMAIL=nbyoung@nbyoung.com
sh "$here/defined.sh" "$corpus/gate-conditions" "$out/project/defined"

# fixture <entry dir> <view> <name> <tablo arguments...>
fixture() {
	dir=$1 view=$2 name=$3
	shift 3
	(cd "$dir" && "$tablo" "$view" "$@" --json) >"$out/render/$view/$name.json" || test $? -eq 1
}

# golden <entry dir> <view> <name> <level> <tabloio arguments...> writes the
# Markdown and the text golden file of one level. The Markdown drops the
# links to task files that standard output carries and the golden files,
# rendered with no link base, do not (TestRealMockups' unlinked).
golden() {
	dir=$1 view=$2 name=$3 level=$4
	shift 4
	(cd "$dir" && "$tabloio" "$view" "$@" --level "$level") |
		sed 's/\[\([^]]*\)\](\.tableaux\/tasks\/[0-9a-f]\{4\}\.yaml)/\1/g' >"$out/render/$view/$name.$level.md"
	(cd "$dir" && "$tabloio" "$view" "$@" --level "$level" --text) >"$out/render/$view/$name.$level.txt"
}

# brief <entry dir> <name> <person> <task> <gate>
brief() {
	(cd "$1" && "$tablo" queue --person "$3" --brief "$4" "$5" --json) >"$out/brief/$2.json"
	(cd "$1" && "$tabloio" queue --person "$3" --brief "$4" "$5") >"$out/brief/$2.txt"
}

c=$corpus/gate-conditions a=$corpus/gate-criteria-alone r=$corpus/gate-conditions-raised d=$out/project/defined

fixture "$c" gates conditions --level provenance
golden "$c" gates conditions detail
golden "$c" gates conditions provenance
fixture "$a" gates criteria-alone --level detail
golden "$a" gates criteria-alone detail
fixture "$r" gates raised --ref main --level detail
golden "$r" gates raised detail --ref main
fixture "$r" gates raised-before --ref before --level detail
golden "$r" gates raised-before detail --ref before

fixture "$c" queue conditions-pat --person pat@example.org --level detail
for l in glance detail; do golden "$c" queue conditions-pat $l --person pat@example.org; done
for p in olive pat; do
	fixture "$d" queue defined-$p --person $p@example.org --level detail
	for l in glance detail; do golden "$d" queue defined-$p $l --person $p@example.org; done
done

brief "$c" conditions-b2c9-design pat@example.org b2c9 design
brief "$d" defined-a9b0-defined pat@example.org a9b0 defined
rm -rf "${out:?}/project"
