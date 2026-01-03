#!/usr/bin/env bash

set -u   # mantenemos, pero NO set -e

FF="./Metric-FF/ff"
OUTDIR="testing"

declare -A MAP=(
  ["BasicLevel"]="BL"
  ["Extension1"]="E1"
  ["Extension3"]="E3"
  ["Extension4"]="E4"
)

GREEN="\e[32m"
RED="\e[31m"
RESET="\e[0m"

start_time=$(date +%s)
last_report=$start_time

jobs_list=()

##############################################################################
# Lanza un test en paralelo
##############################################################################
run_case() {
    local X="$1"
    local B="$2"
    local N="$3"
    local C="$4"

    local prefix="${MAP[$X]}"
    local tag="${prefix}_T${N}"
    local output="${OUTDIR}/${tag}.txt"

    # lanzamos el proceso en background sin buffer
    stdbuf -oL -eL "$FF" -o "${X}.pddl" -f "${B}.pddl" $C > "$output" 2>&1 &
    local pid=$!

    # guardamos info del job
    jobs_list+=("$pid|$tag|$output|$(date +%s)")
}

##############################################################################
# Crear todos los trabajos
##############################################################################

# BasicLevel
for n in 1 2 3; do
    run_case "BasicLevel" "prueba${n}_B" "$n" ""
done

# Extension1
for n in 1 2 3; do
    run_case "Extension1" "prueba${n}" "$n" "-O"
done

# Extension3
for n in 1 2 3; do
    run_case "Extension3" "prueba${n}" "$n" "-O"
done

# Extension4
for n in {1..10}; do
    run_case "Extension4" "prueba${n}" "$n" "-O"
done

total=${#jobs_list[@]}

echo ""
echo "====================================="
echo " Lanzados $total procesos en paralelo"
echo "====================================="
echo ""

##############################################################################
# Monitor
##############################################################################

finished=0

while true; do
    finished=0

    echo ""
    echo "==== PROGRESO ===="

    for entry in "${jobs_list[@]}"; do
        pid="${entry%%|*}"
        rest="${entry#*|}"
        tag="${rest%%|*}"
        rest2="${rest#*|}"
        out="${rest2%%|*}"

        # kill -0 devuelve 0 si el proceso sigue vivo
        if kill -0 "$pid" 2>/dev/null; then
            printf "${RED}STILL_DOING:${RESET}  %-10s -> %-25s\n" "$tag" "$out"
        else
            printf "${GREEN}FINISHED:${RESET}    %-10s -> %-25s\n" "$tag" "$out"
            ((finished++))
        fi
    done

    percent=$(( finished * 100 / total ))
    now=$(date +%s)
    elapsed=$(( now - start_time ))

    echo ""
    echo "Completado: $finished / $total (${percent}%)"
    echo "Tiempo total transcurrido: ${elapsed}s"

    ##################################################################
    # Reporte cada 5 minutos
    ##################################################################
    if (( now - last_report >= 300 )); then
        echo ""
        echo "===== ⏰ REPORTE CADA 5 MINUTOS ====="

        echo "Activos:"
        for entry in "${jobs_list[@]}"; do
            pid="${entry%%|*}"
            tag="${entry#*|}"
            tag="${tag%%|*}"
            kill -0 "$pid" 2>/dev/null && echo "  - $tag"
        done

        echo "Terminados:"
        for entry in "${jobs_list[@]}"; do
            pid="${entry%%|*}"
            tag="${entry#*|}"
            tag="${tag%%|*}"
            ! kill -0 "$pid" 2>/dev/null && echo "  - $tag"
        done

        echo "====================================="
        last_report=$now
    fi

    ##################################################################
    # SI todos acabaron → seguimos mostrando info pero no salimos
    ##################################################################
    if (( finished == total )); then
        echo ""
        echo "====================================="
        echo " TODOS LOS PROCESOS HAN TERMINADO"
        echo " Tiempo total: ${elapsed}s"
        echo "====================================="
        echo ""
        echo "El script sigue activo. Ctrl+C para salir."
    fi

    sleep 5
done
