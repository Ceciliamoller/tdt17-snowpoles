#!/bin/bash
#SBATCH --job-name=snowpoles_cpu
#SBATCH --account=ie-idi
#SBATCH --partition=GPUQ
#SBATCH --time=02:00:00
#SBATCH --mem=16G
#SBATCH --output=slurm_out.txt
#SBATCH --error=slurm_err.txt

module purge
module load Anaconda3/2023.09-0
conda activate snowpoles

# FORCE CPU MODE
export CUDA_VISIBLE_DEVICES=""

yolo detect train \
  model=yolov8n.pt \
  data=/cluster/projects/vc/courses/TDT17/ad/Poles2025/roadpoles_v1/data.yaml \
  epochs=50 \
  imgsz=640 \
  project=training_runs \
  name=cpu

