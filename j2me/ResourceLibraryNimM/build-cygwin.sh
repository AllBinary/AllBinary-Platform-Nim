#!/usr/bin/env bash

# Checks the Nim modules the Nim converter generated with nim check. A module that imports every module of this project
# is checked with the hand written runtime and the Nim sources of the dependencies (META-INF/nim/src of their jars) on
# the path. This project's sources are written to <output>/src for dependent projects.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"
cycle_types="G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/src/main/java/org/allbinary/converter/nim/NimCycleTypes.java"

if [ ! -d "$source_dir" ]; then
    echo "No Nim sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir/src"
# Nim can not compile types of different modules that use each other (Graphics and Image), so NimCycleTypes moves the
# type sections of each group of modules that import each other to one jcycletypes_ module on a copy of the sources,
# and makes every module import the members with a member's superclasses before the member (a Nim method override
# must come after its base method). The changed copy is checked and written to <output>/src.
cp -R "$source_dir/." "$object_dir/src/"
order_edges="$object_dir/order-edges.txt"
cycle_arguments=("$(cygpath -w "$object_dir/src")" "$(cygpath -w "$order_edges")")
if [ -d "$dependency_dir/src" ]; then
    # Like javac, the project's own class wins over a dependency's class of the same name (microemu-midp has the real
    # javax.microedition.midlet.MIDlet, TempMIDP a stand-in): the dependency sources are a copy without those modules, for
    # NimCycleTypes and the check
    mkdir -p "$object_dir/dep"
    cp -R "$dependency_dir/src/." "$object_dir/dep/"
    while IFS= read -r -d '' own; do
        rm -f "$object_dir/dep/${own#"$source_dir"/}"
    done < <(find "$source_dir" -type f -name '*.nim' -print0)
    # A dependency module that imports one of this project's classes was written against a stand-in (TempMIDP's
    # EmulatorViewInterface imports javax.microedition.lcdui.Displayable): with the project's class it can be part of a
    # module cycle of the project (Displayable -> OpenGLESGraphics -> Graphics), which NimCycleTypes only joins inside the
    # project's sources. Like javac compiling it again against the real class, such modules (and the dependency modules that
    # import those, to a fixed point) are checked with the project's sources, and written to <output>/src with them (their
    # types can be in the project's jcycletypes_ modules).
    # Only a real cycle moves a module: it imports a project module AND a project module (or one moved already) imports it.
    # A dependency module that only uses a class the project replaces (MicroEmulatorCustom's ChoiceGroupImageFactory used
    # by midp's ChoiceItem) stays a dependency, like a compiled class for javac.
    imported_modules="$object_dir/imported-own.txt"
    find "$object_dir/src" -type f -name '*.nim' | sed -e "s#^$object_dir/src/##" -e 's#\.nim$##' | sort -u > "$imported_modules"
    own_imports="$object_dir/own-imports.txt"
    find "$object_dir/src" -type f -name '*.nim' -exec grep -h -E '^import [A-Za-z0-9_/]+ as ' {} + | sed -E 's#^import ([A-Za-z0-9_/]+) as .*#\1#' | sort -u > "$own_imports"
    moved_dependencies="$object_dir/moved-dependencies.txt"
    : > "$moved_dependencies"
    while :; do
        moved=0
        while IFS= read -r -d '' dependency; do
            module="${dependency#"$object_dir/dep/"}"
            module="${module%.nim}"
            if grep -qxF "$module" "$own_imports" && grep -E '^import [A-Za-z0-9_/]+ as ' "$dependency" | sed -E 's#^import ([A-Za-z0-9_/]+) as .*#\1#' | grep -qxF -f "$imported_modules"; then
                mkdir -p "$(dirname "$object_dir/src/$module.nim")"
                grep -E '^import [A-Za-z0-9_/]+ as ' "$dependency" | sed -E 's#^import ([A-Za-z0-9_/]+) as .*#\1#' >> "$own_imports"
                mv "$dependency" "$object_dir/src/$module.nim"
                echo "$module" >> "$imported_modules"
                echo "$module" >> "$moved_dependencies"
                moved=1
            fi
        done < <(find "$object_dir/dep" -type f -name '*.nim' -print0)
        [ "$moved" = 1 ] || break
    done
    [ -s "$moved_dependencies" ] && echo "Dependency modules checked with the project's sources: $(wc -l < "$moved_dependencies")"
    dependency_dir="$object_dir/depparent"
    mkdir -p "$dependency_dir"
    mv "$object_dir/dep" "$dependency_dir/src"
    cycle_arguments+=("$(cygpath -w "$dependency_dir/src")")
fi
if ! java "$cycle_types" "${cycle_arguments[@]}"; then
    echo "NimCycleTypes failed: $artifact" >&2
    exit 1
fi
source_dir="$object_dir/src"
cp -R "$source_dir/." "$output_dir/src/"

# Nim module names must be identifiers so the aggregate module is allmodules
aggregate="$object_dir/allmodules.nim"
: > "$aggregate"
count=0
# Modules that import each other are in one group (above), so the only order the aggregate module needs is the
# members with superclasses before their subclasses (tsort of NimCycleTypes "superclassMember member" pairs).
edges="$object_dir/order-edges-all.txt"
: > "$edges"
while IFS= read -r -d '' file; do
    module="${file#"$source_dir"/}"
    module="${module%.nim}"
    echo "$module $module" >> "$edges"
done < <(find "$source_dir" -type f -name '*.nim' -print0 | sort -z)
cat "$order_edges" >> "$edges"
while IFS= read -r module; do
    printf 'import %s as Module%d\n' "$module" "$count" >> "$aggregate"
    count=$((count + 1))
done < <(tsort "$edges" 2>/dev/null)
echo "Nim modules: $count"

# A Windows program can not open a path over 260 characters, which a deep project folder plus a deep package reaches,
# so the check runs on short temporary copies of the runtime, the dependencies, and this project
short_root="$(mktemp -d /tmp/nimXXXXXX)"
trap 'rm -rf "$short_root"' EXIT
mkdir -p "$short_root/r" "$short_root/d" "$short_root/s"
cp -R "$runtime_dir/." "$short_root/r/"
cp -R "$source_dir/." "$short_root/s/"
cp "$aggregate" "$short_root/allmodules.nim"
aggregate="$short_root/allmodules.nim"
paths=(--path:"$(cygpath -w "$short_root/r")" --path:"$(cygpath -w "$short_root/s")")
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_root/d/"
    # Like javac, the project's own class wins over a dependency's class of the same name (microemu-midp has the real
    # javax.microedition.midlet.MIDlet, TempMIDP a stand-in): Nim would otherwise see both modules
    while IFS= read -r -d '' own; do
        rm -f "$short_root/d/${own#"$short_root/s/"}"
    done < <(find "$short_root/s" -type f -name '*.nim' -print0)
    paths+=(--path:"$(cygpath -w "$short_root/d")")
fi

# Nim s17: -d:jStaticCheck turns on each module's jStaticCheck<Class> proc (converter): it calls every static method and
# static field getter, so the bodies of these implicitly generic typedesc procs are checked even when nothing calls them
output="$("$compiler" check --hints:off --warning:UnusedImport:off -d:jStaticCheck "${compiler_flags[@]}" "${paths[@]}" "$(cygpath -w "$aggregate")" 2>&1)"
status=$?
echo "$output"
if [ "$status" = "0" ]; then
    echo "Nim checked: $artifact"
    exit 0
fi
# Like Java, a dependency is not checked again here: its own optional dependencies (TsUtil and LogFormatUtil for
# LogUtil) are not transitive so they are missing. Only errors in this project's modules and the runtime fail the build.
# An error in the Nim standard library (illformed AST in seqs_v2.nim) is reported at the library line after the
# "template/generic instantiation ... from here" chain that led to it: it is a dependency error when the outermost link of
# that chain is in a dependency (NullImage.nim of a dependency that can not see Image). The same holds for an error in a
# generic of the runtime (newJArray of allbinary_java.nim made with a type a dependency can not see).
dependency_path="$(cygpath -w "$short_root/d")"
runtime_path="$(cygpath -w "$short_root/r")"
library_path="$(cygpath -w "$(dirname "$(dirname "$compiler")")/lib")"
# The paths go through the environment: awk -v would read the backslashes of a Windows path as escapes
project_errors="$(echo "$output" | NIM_DEPENDENCY_PATH="$dependency_path" NIM_RUNTIME_PATH="$runtime_path" NIM_LIBRARY_PATH="$library_path" awk '
    BEGIN { dependency = ENVIRON["NIM_DEPENDENCY_PATH"]; runtime = ENVIRON["NIM_RUNTIME_PATH"]; library = ENVIRON["NIM_LIBRARY_PATH"] }
    /\.nim\([0-9]+, [0-9]+\) template\/generic instantiation/ {
        if (origin == "" && index($0, library) != 1 && index($0, runtime) != 1) { origin = $0 }
        next
    }
    /\.nim\([0-9]+, [0-9]+\) Error/ {
        if (index($0, dependency) > 0) { origin = ""; next }
        if ((index($0, library) == 1 || index($0, runtime) == 1) && origin != "" && index(origin, dependency) > 0) { origin = ""; next }
        print
        origin = ""
    }')"
# grep -c reads all of the output: grep -q stops at the first match, and with pipefail the echo it cut off (SIGPIPE on a
# long output of dependency errors) made this test false
error_count="$(echo "$output" | grep -c -E '\.nim\([0-9]+, [0-9]+\) Error')"
if [ -z "$project_errors" ] && [ "$error_count" -gt 0 ]; then
    echo "Nim dependency errors only: $artifact"
    exit 0
fi
echo "Nim build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
