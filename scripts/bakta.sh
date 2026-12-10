#!/bin/bash
set -e

SAMPLE="$1"
CPU="$2"
DATABASE="$3"

echo "SAMPLE : ${SAMPLE}"
echo "CPUS: ${CPU}"
echo "Database is: ${DATABASE}"

MPLCONFIGDIR="./tmp"

bakta --db $DATABASE \
	-v --tmp-dir ./tmp \
	--keep-contig-headers \
	--output ${SAMPLE}_annotation \
	--threads ${CPU} \
	${SAMPLE}.fa

tar -czvf bakta_${SAMPLE}.tar.gz ${SAMPLE}_annotation
