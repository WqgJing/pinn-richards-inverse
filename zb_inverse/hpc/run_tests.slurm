#!/bin/bash
#SBATCH --job-name=zbinv_tests
#SBATCH --account=<your-account>
#SBATCH --partition=cpu-small
#SBATCH --qos=inferno
#SBATCH --cpus-per-task=2
#SBATCH --mem=8G
#SBATCH --ntasks=1
#SBATCH --time=00:30:00
#SBATCH --output=/path/to/project/pinn/zb_inverse/logs/tests_%j.out
#SBATCH --error=/path/to/project/pinn/zb_inverse/logs/tests_%j.out

# Usage: sbatch hpc/run_tests.slurm [name filter ...]
PY=/path/to/project/PINN_inverse/conda_envs/pinn_torch/bin/python   # env python by absolute path ('module' is not available in batch shells here)
cd /path/to/project/pinn/zb_inverse
$PY -u tests/run_tests.py "$@"
