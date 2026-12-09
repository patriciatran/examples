#!/bin/bash
set -e

export EGGNOG_DATA_FIR="$3"
echo "database path is: $EGGNOG_DATA_DIR"

echo "genome to analyse is: $1"
echo "cpus to us: $2"

emapper.py -i $1.fa \
	--itype genome \
	--data_dir $EGGNOG_DATA_DIR --cpu $2 \
	--output $1 --excel \
	--report_orthologs --decorate_gff yes \
	--pfam_realign realign

tar -czvf $1_emapper.tar.gz $1.emapper*

