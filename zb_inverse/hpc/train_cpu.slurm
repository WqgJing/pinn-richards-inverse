#!/bin/bash
#SBATCH --job-name=zbinv_traincpu
#SBATCH --account=<your-account>
#SBATCH --partition=cpu-small
#SBATCH --qos=inferno
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=32G
#SBATCH --time=06:00:00
#SBATCH --output=/path/to/project/pinn/zb_inverse/logs/train_%j.out
#SBATCH --error=/path/to/project/pinn/zb_inverse/logs/train_%j.out

# CPU fallback for scripts/train.py when the GPU queue is long (same arguments as train_gpu.slurm).
PY=/path/to/project/PINN_inverse/conda_envs/pinn_torch/bin/python
export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK MKL_NUM_THREADS=$SLURM_CPUS_PER_TASK
cd /path/to/project/pinn/zb_inverse
echo "job $SLURM_JOB_ID on $(hostname) at $(date); cpus=$SLURM_CPUS_PER_TASK; args: $*"
$PY -u scripts/train.py "$@"
echo "exit=$? at $(date)"
