#!/bin/bash

set -e

CPUS="$1"
SAMPLE="$2"
DB_PATH="$3"

echo "CPUS: ${CPUS}"
echo "SAMPLE: ${SAMPLE}"
echo "DB PATH: ${DB_PATH}"

echo "Start"

ls

#--memory-mapping is used because other we would need to loead 700GB of the database to memory

kraken2 --db ${DB_PATH} \
	--memory-mapping \
	--threads ${CPUS} \
	--output output.txt \
	--use-names \
	--paired \
	${SAMPLE}_1.fastq.gz \
	${SAMPLE}_2.fastq.gz

ls 

echo "end"
