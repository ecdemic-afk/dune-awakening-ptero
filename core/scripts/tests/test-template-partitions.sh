#!/bin/bash
# Regression harness for template_partition_pairs (scripts/lib.sh), which
# prestart.sh uses to seed a world_partition row for every map Funcom's
# world-template.yaml lists.
#
#   bash scripts/tests/test-template-partitions.sh
#
# Must yield the dimension-0 id of every literal map in worldPartitions, and
# nothing from copies (dimension > 0), regex entries or later blocks.

set -u
HERE="$(dirname "$(readlink -f "$0")")"
# shellcheck disable=SC1090
source <(sed -n '/^template_partition_pairs()/,/^}/p' "$HERE/../lib.sh")
T="$(mktemp)"; trap 'rm -f "$T"' EXIT

cat >"$T" <<'YAML'
spec:
  database:
          spec:
            worldPartitions:
            - map: Survival_1
              partitions:
              - dimension: 0
                disable: false
                id: 1
                maxX: 1
            - map: CB_Overland_S_07
              partitions:
              - dimension: 0
                id: 28
            - map: PolarCap_1
              partitions:
              - dimension: 0
                id: 36
              - dimension: 1
                id: 37
            - map: DeepDesert_1
              partitions:
              - dimension: 1
                id: 101
        utilities:
          spec:
            id: 999
  restartScalers:
  - map: ^SH_.*
    size: 1
  serverSets:
  - map: Survival_1
    id: 5
YAML

got="$(template_partition_pairs "$T" | paste -sd' ' -)"
want="(1,'Survival_1') (28,'CB_Overland_S_07') (36,'PolarCap_1')"
if [ "$got" = "$want" ]; then
  echo "  ok   template_partition_pairs"
else
  printf '  FAIL template_partition_pairs\n     got:  %s\n     want: %s\n' "$got" "$want"; exit 1
fi
[ -z "$(template_partition_pairs /nonexistent)" ] && echo "  ok   missing template -> nothing" \
  || { echo "  FAIL missing template"; exit 1; }
