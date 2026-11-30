#!/bin/bash
#SBATCH --job-name=inv_opt
#SBATCH --output=/path/to/project/PINN_inverse/hpc/logs/inverse_optimized_%j.out
#SBATCH --error=/path/to/project/PINN_inverse/hpc/logs/inverse_optimized_%j.err
#SBATCH --account=<your-account>
#SBATCH --partition=gpu-h200
#SBATCH --gres=gpu:h200:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=01:00:00      # 1 hour (expecting faster with optimizations)
#SBATCH --ntasks=1

module load anaconda3/2023.03
source activate /path/to/project/PINN_inverse/conda_envs/pinn_torch

PROJECT_ROOT="/path/to/project/PINN_inverse"
cd "$PROJECT_ROOT"

mkdir -p hpc/logs

echo "========================================"
echo "OPTIMIZED Inverse PINN Training"
echo "========================================"
echo "Optimizations enabled:"
echo "  - AMP (mixed precision)"
echo "  - Use all data points directly (no gradient sampling overhead)"
echo "  - Larger batch size (8000 PDE points)"
echo "  - Reduced print frequency (1000)"
echo "  - Cached Beta distributions"
echo "========================================"
echo "Job ID: $SLURM_JOB_ID"
echo "Node: $SLURM_NODELIST"
echo "Start time: $(date)"

nvidia-smi

CONFIG="configs/inverse_US-PAS_2021_optimized.yaml"
echo "Config file: $CONFIG"
echo "Project root: $(pwd)"

# Run training
python3 -u -m src.run_solver_inverse --config "$CONFIG"

echo "========================================"
echo "End time: $(date)"
echo "========================================"
