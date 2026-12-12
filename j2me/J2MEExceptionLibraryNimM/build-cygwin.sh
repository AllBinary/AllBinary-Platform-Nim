#!/usr/bin/env bash

# Builds and runs the Nim modules the Nim converter generated (check strength 12-09: was nim check only). A module that
# imports every module of this project, with a main that runs the static initializer of every class, is compiled with
# nim c (the hand written runtime and the Nim sources of the dependencies, META-INF/nim/src of their jars, on the path),
# linked and run. This project's sources are written to <output>/src for dependent projects.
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
ordered="$object_dir/modules-ordered.txt"
tsort "$edges" > "$ordered" 2>/dev/null
echo "Nim modules: $(wc -l < "$ordered")"
# Nim check c8: every module of the project is in the program (tsort lists each one), and a project folder without any
# .nim file is reported as having no sources (it was "Nim checked" without a compile)
own_modules="$object_dir/own-modules.txt"
: > "$own_modules"
while IFS= read -r -d '' file; do
    module="${file#"$source_dir"/}"
    echo "${module%.nim}" >> "$own_modules"
done < <(find "$source_dir" -type f -name '*.nim' -print0)
module_files="$(wc -l < "$own_modules")"
if [ "$module_files" = "0" ]; then
    echo "No Nim sources (no .nim files): $artifact"
    exit 0
fi
missing_modules="$(grep -c -v -x -F -f "$ordered" "$own_modules")"
if [ "$missing_modules" != "0" ]; then
    echo "Nim module order misses $missing_modules of $module_files modules"
    echo "Nim build failed: $artifact" >&2
    [ "$fail_on_error" = "true" ] && exit 1
    exit 0
fi

# A Windows program can not open a path over 260 characters, which a deep project folder plus a deep package reaches,
# so the build runs on short temporary copies of the runtime, the dependencies, and this project
short_root="$(mktemp -d /tmp/nimXXXXXX)"
trap 'rm -rf "$short_root"' EXIT
mkdir -p "$short_root/r" "$short_root/d" "$short_root/s"
cp -R "$runtime_dir/." "$short_root/r/"
cp -R "$source_dir/." "$short_root/s/"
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

# Nim check strength 12-09 (Teal/C3/Hare precedent): nim check only type checked the modules, and a project whose only
# errors were in dependency modules passed ("Nim dependency errors only"). Now the modules are compiled to C, linked into
# a program (nim c, a MinGW gcc) whose main runs the static initializer of every class of the project, and run: every
# error fails the project wherever it is (a dependency error is fixed in the dependency, its pom or the converter), and so
# do a link error, a crash, a non-zero exit, a timeout, and a missing or wrong "Nim static initializers run" line (c8: the
# "Nim run key" line of this build and that count line must be the last two lines of the run). An
# exception a static initializer leaves is reported and counted and the run goes on (Java: ExceptionInInitializerError for
# the class's first user only).
# Nim s17: -d:jStaticCheck turns on each module's jStaticCheck<Class> proc (converter): it calls every static method and
# static field getter, so the bodies of these implicitly generic typedesc procs are checked even when nothing calls them.
# -d:jClinits turns on the jclinit<Class> procs (converter nimClinitProc) and the runtime's static initializer reporting
# (allbinary_java.nim jClinitLeft / jStaticBlock; java/lang/Thread.nim does not run started threads, C3 precedent).
# NIM_GCC overrides the C compiler (a native MinGW gcc: Cygwin's gcc makes no Windows program Nim can use),
# NIM_PARALLEL_BUILD the number of gcc processes, NIM_RUN_TIMEOUT a program's run timeout in seconds.
# Off by default (Nim s9 swt): NIM_CHECK_GROUPS="prefixA+prefixB prefixC ..." builds one program per group, one nim
# process after the other, so no single nim process holds the whole project (swt: about 8 GB in one process). A group is
# module path prefixes joined by '+'; a prefix ending in '*' matches modules directly in that folder whose name starts
# with it; <folder>/J matches the modules directly in <folder>. A module is in the first group that matches it, and every
# module must be in one. NIM_CHECK_ERRORMAX="<group>=N ..." adds --errorMax:N to a group, NIM_CHECK_WRAPPER is a command
# prefix for each nim process (a memory watchdog). Precedent: Lean LEAN_JOIN_LINES, Teal split run parts.
gcc_exe="${NIM_GCC:-C:/AIOGnuCOBOL/mingw64/bin/gcc.exe}"
parallel_build="${NIM_PARALLEL_BUILD:-4}"
run_timeout="${NIM_RUN_TIMEOUT:-300}"
case "$run_timeout" in ''|*[!0-9]*) run_timeout=300;; esac
groups="${NIM_CHECK_GROUPS:-}"
[ -n "$groups" ] || groups="ALL"
# module -> group index (first matching group)
group_of="$object_dir/module-groups.txt"
: > "$group_of"
unassigned=0
while IFS= read -r module; do
    group_index=0
    found=""
    for group in $groups; do
        for prefix in ${group//+/ }; do
            case "$prefix" in
                ALL) found=1 ;;
                *'*') base="${prefix%\*}"; rest="${module#"$base"}"; [ "$rest" != "$module" ] && [ "${rest#*/}" = "$rest" ] && found=1 ;;
                */J) folder="${prefix%/J}/"; rest="${module#"$folder"}"; [ "$rest" != "$module" ] && [ "${rest#*/}" = "$rest" ] && found=1 ;;
                *) [ "${module#"$prefix"/}" != "$module" ] && found=1 ;;
            esac
            [ -n "$found" ] && break
        done
        [ -n "$found" ] && break
        group_index=$((group_index + 1))
    done
    if [ -n "$found" ]; then
        echo "$group_index $module" >> "$group_of"
    else
        unassigned=$((unassigned + 1))
    fi
done < "$ordered"
# Nim check c8: a random key per build; the program prints it right before its count line
run_key="k$(date +%s%N)x$RANDOM$RANDOM$RANDOM$$"
status=0
run_status=0
error_count=0
clinits_total=0
run_total=0
left_total=0
group_index=0
for group in $groups; do
    # the group's modules in the import order, the group program with its main
    aggregate="$short_root/allmodules$group_index.nim"
    : > "$aggregate"
    clinit_calls="$short_root/clinit-calls$group_index.txt"
    : > "$clinit_calls"
    count=0
    clinits=0
    while IFS= read -r line; do
        [ "${line%% *}" = "$group_index" ] || continue
        module="${line#* }"
        printf 'import %s as Module%d\n' "$module" "$count" >> "$aggregate"
        # the static initializer procs of the module's classes (converter nimClinitProc)
        while IFS= read -r clinit; do
            clinit="${clinit#    proc }"
            clinit="${clinit%%\**}"
            printf 'jrunClinit("%s.%s", Module%d.%s)\n' "$module" "${clinit#jclinit}" "$count" "$clinit" >> "$clinit_calls"
            clinits=$((clinits + 1))
        done < <(grep -E '^    proc jclinit[A-Za-z0-9_]+\*\(\) =' "$source_dir/$module.nim")
        count=$((count + 1))
    done < "$group_of"
    {
        echo 'import allbinary_java'
        echo 'var jclinitsRun = 0'
        echo 'proc jrunClinit(name: string, clinit: proc () {.nimcall.}) ='
        echo '    jGuardedClinit(name, clinit)'
        echo '    inc jclinitsRun'
        cat "$clinit_calls"
        echo "stdout.writeLine(\"Nim run key: $run_key\")"
        echo 'stdout.writeLine("Nim static initializers run: " & $jclinitsRun & " (" & $jClinitLeftCount & " left an exception)")'
        echo 'stdout.flushFile()'
        # Coordinator 12-09: only a Java throwable is report-and-continue; a Nim error/defect or a crash in a static
        # initializer (allbinary_java.nim jClinitFailedCount) fails the program, so the module fails
        echo 'if jClinitFailedCount > 0:'
        echo '    stdout.writeLine("Nim static initializers failed: " & $jClinitFailedCount)'
        echo '    stdout.flushFile()'
        echo '    quit(1)'
    } >> "$aggregate"
    cp "$aggregate" "$object_dir/"
    group_index=$((group_index + 1))
    [ "$count" -gt 0 ] || continue
    clinits_total=$((clinits_total + clinits))
    [ "$groups" = "ALL" ] || echo "Nim group $group_index: $group ($count modules, $clinits static initializers)"
    echo "Nim static initializers: $clinits"
    group_flags=()
    for group_errormax in ${NIM_CHECK_ERRORMAX:-}; do
        [ "${group_errormax%%=*}" = "$group" ] && group_flags=(--errorMax:"${group_errormax#*=}")
    done
    program="$short_root/allbinary_nim_${artifact}_clinits$group_index.exe"
    output="$(${NIM_CHECK_WRAPPER:-} "$compiler" c --hints:off --warning:UnusedImport:off -d:jStaticCheck -d:jClinits "${compiler_flags[@]}" "${group_flags[@]}" "${paths[@]}" --nimcache:"$(cygpath -w "$short_root/nc$group_index")" --cc:gcc --gcc.exe:"$gcc_exe" --gcc.linkerexe:"$gcc_exe" --passL:-static --parallelBuild:"$parallel_build" -o:"$(cygpath -w "$program")" "$(cygpath -w "$aggregate")" 2>&1)"
    group_status=$?
    echo "$output"
    error_count=$((error_count + $(echo "$output" | grep -c -E '\.nim\([0-9]+, [0-9]+\) Error|^Error: ')))
    if [ "$group_status" = "0" ] && [ -f "$program" ]; then
        echo "Nim compiled: $artifact"
        run="$(cd "$short_root" && timeout "$run_timeout" "$program" 2>&1 | tr -d '\r')"
        group_run_status=$?
        echo "$run" | grep -E '^Nim static initializer .* (left exception |FAILED )'
        echo "$run" | grep -v -E '^Nim static initializer .* (left exception |FAILED )' | tail -20
        # Nim check c8 (XD Pascal / Cyber precedent): the LAST two non-empty lines of the run (CR dropped above) must be
        # exactly the key line of this build (a random key a program can not print) and the count line with this
        # program's N; its exception count must equal the number of "left exception" reports. No retry.
        last_two="$(printf '%s\n' "$run" | grep -v -E '^[[:space:]]*$' | tail -2)"
        expected_key="Nim run key: $run_key"
        count_line=""
        if [ "${last_two%%$'\n'*}" = "$expected_key" ]; then
            count_line="${last_two#*$'\n'}"
            case "$count_line" in
                "Nim static initializers run: $clinits ("*" left an exception)") ;;
                *) count_line="" ;;
            esac
        fi
        if [ -n "$count_line" ]; then
            left="${count_line#*(}"
            left="${left%% *}"
            reports="$(printf '%s\n' "$run" | grep -c -E '^Nim static initializer .* left exception ')"
            case "$left" in
                ''|*[!0-9]*) count_line="" ;;
                *) [ "$left" = "$reports" ] || { echo "Nim static initializer count line says $left left an exception, $reports reported"; count_line=""; } ;;
            esac
        fi
        if [ -z "$count_line" ]; then
            echo "Nim static initializer key and count lines are not the last two lines, or not $clinits"
            [ "$group_run_status" = "0" ] && group_run_status=1
        fi
        if [ -n "$count_line" ]; then
            run_total=$((run_total + clinits))
            left_total=$((left_total + left))
        fi
        [ "$group_run_status" != "0" ] && echo "Nim run failed: exit $group_run_status" && run_status=$group_run_status
    else
        [ "$group_status" = "0" ] && group_status=1
        status=$group_status
    fi
done
if [ "$unassigned" != "0" ]; then
    echo "NIM_CHECK_GROUPS leaves $unassigned modules out"
    [ "$status" = "0" ] && status=1
fi
[ "$groups" = "ALL" ] || echo "Nim static initializers run (all groups): $run_total of $clinits_total ($left_total left an exception)"
if [ "$status" = "0" ] && [ "$run_status" = "0" ] && [ "$run_total" = "$clinits_total" ]; then
    echo "Nim checked: $artifact"
    exit 0
fi
echo "Nim errors: $error_count (nim c exit $status, run exit $run_status)"
echo "Nim build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
