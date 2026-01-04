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

##############################################################################
# Ejecuta UN test y espera a que termine
##############################################################################
run_case() {
    local X="$1"   # dominio
    local B="$2"   # problema sin .pddl
    local N="$3"   # nº prueba dentro del dominio
    local C="$4"   # flag

    local prefix="${MAP[$X]}"
    local tag="${prefix}_T${N}"
    local output="${OUTDIR}/${tag}.txt"

    echo ""
    echo "-------------------------------------"
    echo " Ejecutando: $tag"
    echo " Salida: $output"
    echo "-------------------------------------"

    # 🔥 SIN BUFFER
    stdbuf -oL -eL "$FF" -o "${X}.pddl" -f "${B}.pddl" $C > "$output" 2>&1

    echo -e "${GREEN}FINISHED:${RESET}  $tag"
}

##############################################################################
# Crear lista de dominios y el máximo número de pruebas
##############################################################################
DOMAINS=("BasicLevel" "Extension1" "Extension3" "Extension4")
declare -A MAX_TESTS
MAX_TESTS["BasicLevel"]=3
MAX_TESTS["Extension1"]=3
MAX_TESTS["Extension3"]=3
MAX_TESTS["Extension4"]=10

##############################################################################
# Bucle SECUENCIAL POR NÚMERO DE PRUEBA
##############################################################################
total=0
for dom in "${DOMAINS[@]}"; do
    total=$((total + MAX_TESTS[$dom]))
done
finished=0

echo ""
echo "====================================="
echo " Se ejecutarán $total procesos (uno a uno, por número de prueba)"
echo "====================================="
echo ""

# determinar el máximo de pruebas a ejecutar (para recorrer todas)
MAX_N=0
for dom in "${DOMAINS[@]}"; do
    (( MAX_TESTS[$dom] > MAX_N )) && MAX_N=${MAX_TESTS[$dom]}
done

# bucle por número de prueba
for n in $(seq 1 $MAX_N); do
    for dom in "${DOMAINS[@]}"; do
        # si el dominio tiene esta prueba
        if (( n <= MAX_TESTS[$dom] )); then
            # determinar nombre del archivo
            if [[ "$dom" == "BasicLevel" ]]; then
                B="prueba${n}_B"
            else
                B="prueba${n}"
            fi

            # bandera si aplica
            if [[ "$dom" == "Extension1" || "$dom" == "Extension3" || "$dom" == "Extension4" ]]; then
                C="-O"
            else
                C=""
            fi

            ((finished++))
            percent=$(( finished * 100 / total ))
            now=$(date +%s)
            elapsed=$(( now - start_time ))

            echo ""
            echo "==== PROGRESO ===="
            echo "Ejecutando tarea ${finished} / ${total}  (${percent}%)"
            echo "Tiempo transcurrido: ${elapsed}s"

            run_case "$dom" "$B" "$n" "$C"
        fi
    done
done

##############################################################################
# FIN
##############################################################################
now=$(date +%s)
elapsed=$(( now - start_time ))

echo ""
echo "====================================="
echo " TODOS LOS PROCESOS HAN TERMINADO"
echo " Tiempo total: ${elapsed}s"
echo "====================================="
echo ""
echo "El script ha terminado."
