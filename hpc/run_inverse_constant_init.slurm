#!/bin/bash
#SBATCH --job-name=inv_sep_samp
#SBATCH --output=/path/to/project/PINN_inverse/hpc/logs/inverse_sep_sampling_%j.out
#SBATCH --error=/path/to/project/PINN_inverse/hpc/logs/inverse_sep_sampling_%j.err
#SBATCH --account=<your-account>
#SBATCH --partition=gpu-h200
#SBATCH --gres=gpu:h200:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=02:00:00      # 2 hours for 20k epochs
#SBATCH --ntasks=1

module load anaconda3/2023.03
source activate /path/to/project/PINN_inverse/conda_envs/pinn_torch

PROJECT_ROOT="/path/to/project/PINN_inverse"
cd "$PROJECT_ROOT"

mkdir -p hpc/logs

echo "========================================"
echo "SEPARATE SAMPLING TEST - Inverse PINN"
echo "Flux BC: q_surf gradient-based (800 samples)"
echo "Theta: theta gradient-based (500 samples)"
echo "========================================"
echo "Job ID: $SLURM_JOB_ID"
echo "Node: $SLURM_NODELIST"
echo "Start time: $(date)"

nvidia-smi

CONFIG="configs/inverse_US-PAS_2021_constant_init.yaml"
echo "Config file: $CONFIG"
echo "Project root: $(pwd)"

python3 -u -m src.run_solver_inverse --config "$CONFIG"

echo "========================================"
echo "End time: $(date)"
echo "========================================"
