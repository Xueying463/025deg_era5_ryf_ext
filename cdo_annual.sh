#!/bin/bash
#PBS -N annual_499
#PBS -P e14
#PBS -q normal
#PBS -l walltime=10:00:00
#PBS -l ncpus=1
#PBS -l mem=16GB
#PBS -l jobfs=10GB
#PBS -l storage=scratch/e14
#PBS -l wd

module load nco
cd /scratch/e14/xw8942/access-om2/archive/025_era5_ryf_30_v2-control-30-v2-473c88eb/ || exit 1

echo "Job started at: $(date)"

for dir in output{466..499}; do
    if [ -d "$dir/ocean" ]; then
        echo "Processing directory: $dir"
        for input_file in $dir/ocean/ocean-3d*monthly-mean*.nc; do
            if [ -f "$input_file" ]; then
                output_file="${input_file//monthly/annual}"
                
                echo "Calculating: $(basename $output_file)"
                ncra -O "$input_file" "$output_file"
            fi
        done
    fi
done

echo "Job finished at: $(date)"