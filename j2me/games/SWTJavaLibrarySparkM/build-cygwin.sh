#!/usr/bin/env bash

# SPARK build (made from the Ada build-cygwin.sh by planned_language_build/spark; the Ada steps are unchanged).
# After the GNAT compile of every unit, the SPARK check runs on the subprograms the converter marked SPARK_Mode On
# (spark/JavaAsXmlToSPARK.xsl: pure scalar Java methods become Name_SPARK subprograms with SPARK_Mode On; packages have
# no SPARK_Mode, so GNATprove analyzes only those subprograms):
# 1. Subset check (always): each SPARK_Mode On body must not contain This, access types/attributes, allocators, raise,
#    exception handlers, goto, Unbounded_String or a runtime call other than the scalar Java bit helpers (the SPARK
#    code is in the package bodies Pkg.Class_SPARK, see spark/JavaAsXmlToSPARK.xsl).
# 2. GNATprove (when installed): gnatprove --mode=$SPARK_GNATPROVE_MODE (default flow) on the units with SPARK_Mode On.
#    Found from SPARK_GNATPROVE (path of gnatprove.exe), PATH, or the Alire toolchain cache. A missing GNATprove is a
#    failure (SPARK Tier 3: SPARK_REQUIRE_GNATPROVE defaults to true; SPARK_REQUIRE_GNATPROVE=false allows a build
#    with the subset check only). SPARK_GNATPROVE_JOBS sets gnatprove -j (default 1, one process).
# 3. Static initializers (Ada precedent: compiled, not run): Java static fields/blocks are the elaboration code of the
#    package bodies; every unit is compiled like Ada, and the count line "SPARK static initializers compiled: N" gives
#    the compiled package bodies whose elaboration part has a statement other than null.
# Builds the generated Ada sources with the Cygwin GNAT toolchain.
# The ADA converter generates .adb files that contain only the package body.
# The ADS converter generates .ads files that contain only the package spec.
# gnatchop renames both to GNAT unit file names. Java annotations and interfaces have no body so their .adb files only have comments and are skipped.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
object_dir="$(cygpath -u "$2")"
archive_dir="$(cygpath -u "$3")"
ada_output_dir="$(cygpath -u "$4")"
archive="$archive_dir/lib$5.a"
ada_standard="$6"
read -r -a compiler_flags <<< "$7"
fail_on_error="$8"
shift 8

split_dir="$object_dir/split"
dependency_split_dir="$object_dir/split-dependencies"
compiled_dir="$object_dir/compiled"

rm -rf "$split_dir" "$dependency_split_dir" "$compiled_dir"
mkdir -p "$split_dir" "$dependency_split_dir" "$compiled_dir" "$archive_dir" "$ada_output_dir"

failures=()

# gnatchop works with GNAT-TEMP files in its current directory. Each build chops in its own directory so builds that
# run at the same time do not share them.
chop_dir="$object_dir/chop"
mkdir -p "$chop_dir"

# Chops one source and checks that every file gnatchop lists was written. A chop that reports success without
# writing a unit such as javax-microedition-lcdui-ticker_package.ads is retried.
chop_source() {
    local output_dir="$1"
    local source="$2"
    local attempt
    local listing
    local file
    local missing
    for attempt in 1 2 3; do
        if ! listing="$(cd "$chop_dir" && gnatchop -w -r "$ada_standard" "$source" "$output_dir" 2>&1)"; then
            echo "gnatchop failed: $source" >&2
            echo "$listing" >&2
            failures+=("gnatchop $source")
            return
        fi
        missing=""
        while IFS= read -r file; do
            file="${file#"${file%%[![:space:]]*}"}"
            [ -z "$file" ] && continue
            # Only a Windows path is converted because cygpath -u breaks a long path such as one of 250 characters
            case "$file" in
                [A-Za-z]:*) file="$(cygpath -u "$file")" ;;
            esac
            [ -f "$file" ] || missing="$missing $file"
        done < <(printf '%s\n' "$listing" | grep -E '^[[:space:]]+[^[:space:]]')
        if [ -z "$missing" ]; then
            return
        fi
        echo "gnatchop attempt $attempt did not write:$missing" >&2
    done
    failures+=("gnatchop $source did not write:$missing")
}

# Chops all sources of one directory and extension with ONE gnatchop run (one process per file took most of the build:
# about 310 runs for the runtime, the jsinterop stubs and ada-dependencies). gnatchop handles the files in the given
# order like the one file runs did, and every file it lists must have been written. When the run fails or misses a
# file, each source is chopped alone again with chop_source (same retries and failure records as before).
# ADA_CHOP_BATCH=false chops one file per run as before.
chop_batch() {
    local output_dir="$1"
    shift
    local listing
    local file
    local missing=""
    if [ "${ADA_CHOP_BATCH:-true}" != "false" ] && listing="$(cd "$chop_dir" && gnatchop -w -r "$ada_standard" "$@" "$output_dir" 2>&1)"; then
        while IFS= read -r file; do
            file="${file#"${file%%[![:space:]]*}"}"
            [ -z "$file" ] && continue
            case "$file" in
                [A-Za-z]:*) file="$(cygpath -u "$file")" ;;
            esac
            [ -f "$file" ] || missing="$missing $file"
        done < <(printf '%s\n' "$listing" | grep -E '^[[:space:]]+[^[:space:]]')
        [ -z "$missing" ] && return
        echo "gnatchop batch did not write:$missing (chopping one file at a time)" >&2
    elif [ "${ADA_CHOP_BATCH:-true}" != "false" ]; then
        echo "gnatchop batch failed (chopping one file at a time)" >&2
    fi
    for file in "$@"; do
        chop_source "$output_dir" "$file"
    done
}

chop_sources() {
    local output_dir="$1"
    local input_dir="$2"
    local extension
    local source
    local sources
    for extension in adb ads; do
        sources=()
        while IFS= read -r -d '' source; do
            if ! grep -qvE '^[[:space:]]*(--.*)?$' "$source"; then
                continue
            fi
            sources+=("$source")
        done < <(find "$input_dir" -type f -name "*.$extension" -print0 | sort -z)
        [ "${#sources[@]}" -gt 0 ] && chop_batch "$output_dir" "${sources[@]}"
    done
}

# Dependencies such as the AllBinary_Java runtime and jsinterop annotations are only used for compiling against
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        chop_sources "$dependency_split_dir" "$dependency_dir"
    else
        echo "Warning: Ada dependency source directory does not exist: $dependency_dir" >&2
    fi
done

chop_sources "$split_dir" "$source_dir"

# Java packages become Ada parent packages such as org.allbinary.logic so generate any parent package that does not exist
while IFS= read -r -d '' spec; do
    unit="$(basename "$spec" .ads)"
    parent="${unit%-*}"
    while [ "$parent" != "$unit" ]; do
        if [ ! -f "$split_dir/$parent.ads" ] && [ ! -f "$dependency_split_dir/$parent.ads" ]; then
            parent_name="${parent//-/.}"
            printf 'package %s is\nend %s;\n' "$parent_name" "$parent_name" > "$dependency_split_dir/$parent.ads"
        fi
        unit="$parent"
        parent="${unit%-*}"
    done
done < <(find "$split_dir" "$dependency_split_dir" -type f -name '*.ads' -print0)

# Compile the body when it exists otherwise the spec. The units only read the split specs, so they are compiled in
# parallel (ADA_COMPILE_JOBS, default the processor count up to 8; 1 compiles one at a time). Each compile's messages are
# kept and shown in the unit order afterwards, and objects/failures are recorded in that order, as the serial loop did.
units=()
while IFS= read -r -d '' spec; do
    body="${spec%.ads}.adb"
    if [ -f "$body" ]; then
        units+=("$body")
    else
        units+=("$spec")
    fi
done < <(find "$split_dir" -type f -name '*.ads' -print0 | sort -z)

while IFS= read -r -d '' body; do
    if [ ! -f "${body%.adb}.ads" ]; then
        units+=("$body")
    fi
done < <(find "$split_dir" -type f -name '*.adb' -print0 | sort -z)

compile_jobs="${ADA_COMPILE_JOBS:-$(nproc 2> /dev/null || echo 1)}"
[ "$compile_jobs" -gt 8 ] 2> /dev/null && compile_jobs=8
[ "$compile_jobs" -ge 1 ] 2> /dev/null || compile_jobs=1
compile_log_dir="$object_dir/compile-logs"
rm -rf "$compile_log_dir"
mkdir -p "$compile_log_dir"
running=0
for index in "${!units[@]}"; do
    (cd "$compiled_dir" && gcc -c "$ada_standard" "${compiler_flags[@]}" -I"$split_dir" -I"$dependency_split_dir" "${units[$index]}" > "$compile_log_dir/$index.log" 2>&1; echo $? > "$compile_log_dir/$index.status") &
    running=$((running + 1))
    if [ "$running" -ge "$compile_jobs" ]; then
        wait -n 2> /dev/null || wait
        running=$((running - 1))
    fi
done
wait

objects=()
for index in "${!units[@]}"; do
    source="${units[$index]}"
    cat "$compile_log_dir/$index.log" >&2
    if [ "$(cat "$compile_log_dir/$index.status" 2> /dev/null)" = "0" ]; then
        objects+=("$compiled_dir/$(basename "${source%.*}").o")
    else
        failures+=("compile $source")
    fi
done

rm -f "$archive"
if [ "${#objects[@]}" -gt 0 ]; then
    ar rcs "$archive" "${objects[@]}"
    cp "$compiled_dir"/*.ali "$archive_dir"/ 2> /dev/null || true
fi
cp "$split_dir"/. "$ada_output_dir"/ -R

# ===== SPARK check =====
# The converter puts the SPARK code in package bodies "package body Pkg.Class_SPARK with SPARK_Mode => On is" (one unit
# per class with pure scalar methods, one procedure Name_SPARK per method).
spark_units=()
spark_subprograms=0
while IFS= read -r -d '' body; do
    if grep -q '^package body .* with SPARK_Mode => On is[[:space:]]*$' "$body"; then
        spark_units+=("$body")
        count="$(grep -cE '^   procedure [A-Za-z0-9_]+_SPARK \(' "$body")"
        spark_subprograms=$((spark_subprograms + count))
        regions="$(sed -n '/^package body .* with SPARK_Mode => On is[[:space:]]*$/,/^end [A-Za-z0-9_.]*_SPARK;[[:space:]]*$/p' "$body")"
        violations="$(printf '%s\n' "$regions" | sed 's/--.*$//' | grep -inE "\bThis\b|\baccess\b|'(Unchecked_)?Access|\bnew\b|\braise\b|\bexception\b|\bgoto\b|Unbounded_String|Java_Object|\bwhen others\b" )"
        calls="$(printf '%s\n' "$regions" | sed 's/--.*$//' | grep -oE '\bJava_[A-Za-z_]+' | grep -vxE 'Java_(Result|And|Or|Xor|Not|Shift_Left|Shift_Right|Shift_Right_Arithmetic)' | sort -u)"
        if [ -n "$violations" ] || [ -n "$calls" ]; then
            echo "SPARK subset violation in $body:" >&2
            [ -n "$violations" ] && printf '%s\n' "$violations" >&2
            [ -n "$calls" ] && printf 'non SPARK runtime call: %s\n' $calls >&2
            failures+=("spark subset $body")
        fi
    fi
done < <(find "$split_dir" -type f -name '*.adb' -print0 | sort -z)
echo "SPARK_Mode On subprograms: $spark_subprograms in ${#spark_units[@]} units"
# Every SPARK unit the converter wrote must have been found by the check above
spark_files="$(find "$split_dir" -type f -name '*_spark.adb' | wc -l)"
if [ "$spark_files" -ne "${#spark_units[@]}" ]; then
    echo "SPARK check found ${#spark_units[@]} of $spark_files *_spark.adb units" >&2
    failures+=("spark unit count")
fi

# SPARK_GNATPROVE is a Windows path such as C:/gnatprove-x86_64-windows64-16.2.0-1/bin/gnatprove.exe (an MSYS shell
# rewrites POSIX paths in the environment of Windows programs such as mvn)
# SPARK_GNATPROVE=none skips GNATprove (only the subset check runs).
gnatprove_exe="${SPARK_GNATPROVE:-}"
case "$gnatprove_exe" in
    [A-Za-z]:*) gnatprove_exe="$(cygpath -u "$gnatprove_exe")" ;;
esac
if [ "$gnatprove_exe" = "none" ]; then
    gnatprove_exe="/nonexistent/gnatprove"
elif [ -z "$gnatprove_exe" ]; then
    gnatprove_exe="$(command -v gnatprove 2> /dev/null || true)"
fi
if [ -z "$gnatprove_exe" ]; then
    for candidate in /cygdrive/c/gnatprove-*/bin/gnatprove.exe /c/gnatprove-*/bin/gnatprove.exe /cygdrive/c/Users/*/AppData/Local/alire/cache/toolchains/gnatprove*/bin/gnatprove.exe; do
        [ -x "$candidate" ] && gnatprove_exe="$candidate"
    done
fi
if [ -n "$gnatprove_exe" ] && [ -x "$gnatprove_exe" ]; then
    if [ "${#spark_units[@]}" -gt 0 ]; then
        prove_dir="$object_dir/gnatprove"
        rm -rf "$prove_dir"
        mkdir -p "$prove_dir"
        # GNATprove runs on copies of the split sources in a short Cygwin /tmp folder and writes its objects there: under a
        # deep target folder a Windows path of a long unit name passed 260 characters (gnat2why failed to spawn with
        # ERRNO = 2, or reported an invalid path name).
        prove_work="$(mktemp -d /tmp/spark_prove.XXXXXX)"
        mkdir -p "$prove_work/obj" "$prove_work/s" "$prove_work/d"
        cp -R "$split_dir"/. "$prove_work/s/"
        cp -R "$dependency_split_dir"/. "$prove_work/d/"
        split_windows="$(cygpath -m "$prove_work/s")"
        dependency_windows="$(cygpath -m "$prove_work/d")"
        cat > "$prove_work/spark_check.gpr" << GPR
project Spark_Check is
   for Source_Dirs use ("$split_windows", "$dependency_windows");
   for Object_Dir use "obj";
   package Compiler is
      for Default_Switches ("Ada") use ("$ada_standard");
   end Compiler;
end Spark_Check;
GPR
        unit_names=()
        for unit in "${spark_units[@]}"; do
            unit_names+=("$(basename "$unit")")
        done
        prove_log="$prove_dir/gnatprove.log"
        # GNATprove (FSF 16) has no Ada run-time of its own. SPARK_RTS is the folder with adainclude/adalib of a GNAT of the
        # same major version (Windows path); otherwise the run-time of the Cygwin GNAT that compiles the Ada is used, which
        # GNATprove 16 rejects in a-strunb.ads (Finalize_Storage_Only). Without SPARK_RTS (a NetBeans/Maven build has no such
        # variable) the installed GNAT 15.3 run-time is the default. Unproved checks are errors (exit 1).
        default_rts="C:/gnat-x86_64-windows64-15.3.0-1/lib/gcc/x86_64-w64-mingw32/15.3.0"
        if [ -z "${SPARK_RTS:-}" ] && [ -d "$(cygpath -u "$default_rts")/adainclude" ]; then
            SPARK_RTS="$default_rts"
        fi
        runtime_dir="${SPARK_RTS:-$(cygpath -m "$(dirname "$(gcc -print-file-name=adainclude)")")}"
        cp "$prove_work/spark_check.gpr" "$prove_dir/"
        if (cd "$prove_work" && "$gnatprove_exe" -P spark_check.gpr --RTS="$runtime_dir" --mode="${SPARK_GNATPROVE_MODE:-flow}" --checks-as-errors=on --report=fail -j"${SPARK_GNATPROVE_JOBS:-1}" -u "${unit_names[@]}") > "$prove_log" 2>&1 \
            && ! grep -qE '^ *(error|high|medium):' "$prove_log"; then
            echo "GNATprove ${SPARK_GNATPROVE_MODE:-flow}: ${#spark_units[@]} units passed"
        else
            cat "$prove_log" >&2
            failures+=("gnatprove")
        fi
        rm -rf "${prove_work:?}"
    else
        echo "GNATprove: no SPARK_Mode On units in this module"
    fi
else
    echo "GNATprove not run (not installed or SPARK_GNATPROVE=none): only the SPARK subset check ran"
    if [ "${SPARK_REQUIRE_GNATPROVE:-true}" = "true" ]; then
        failures+=("gnatprove not installed")
    fi
fi

# Static initializers (SPARK Tier 3; Ada precedent: compiled with the unit, not run): a compiled package body whose
# elaboration part (begin ... end Pkg;) has a statement other than null holds the class's Java static initialization.
static_initializers=0
static_statements=0
for index in "${!units[@]}"; do
    source="${units[$index]}"
    case "$source" in
        *.adb) ;;
        *) continue ;;
    esac
    [ "$(cat "$compile_log_dir/$index.status" 2> /dev/null)" = "0" ] || continue
    count="$(sed -n '/^begin[[:space:]]*$/,/^end [A-Za-z0-9_.]*;[[:space:]]*$/p' "$source" | sed 's/--.*$//' | grep -vE '^begin[[:space:]]*$|^end [A-Za-z0-9_.]*;[[:space:]]*$|^[[:space:]]*(null;)?[[:space:]]*$' | grep -c ';')"
    if [ "$count" -gt 0 ]; then
        static_initializers=$((static_initializers + 1))
        static_statements=$((static_statements + count))
    fi
done
echo "SPARK static initializers compiled: $static_initializers ($static_statements statements)"

echo "SPARK (Ada) units compiled: ${#objects[@]}"
if [ "${#failures[@]}" -gt 0 ]; then
    echo "SPARK build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
