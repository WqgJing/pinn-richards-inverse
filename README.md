# pinn-richards-inverse

A physics-informed neural network (PINN) that estimates the depth of a shallow water table, z_b(t), from surface soil moisture and the surface water flux.

The network predicts pressure head h(z, t) in the 1-D Richards equation with van Genuchten soil, and z_b(t) is a spline trained together with it. The loss combines the PDE residual, the flux condition at the surface, h = 0 at the water table, and the misfit to observed surface moisture.

`zb_inverse/` holds a newer version of the method; see its README.

## Usage

    pip install -r requirements.txt
    python -m src.run_solver_inverse --config configs/inverse_US-PAS_2021_BEST.yaml

Add `--synthetic` to run on a synthetic case. On a SLURM cluster, from `hpc/`: `sbatch run_inverse_US-PAS.slurm configs/<name>.yaml`.

Input is one NPZ file per site with `times`, `qsurf` (m/s, positive upward), `smap_sm`, and optionally `zb` for scoring. Site data are not included.

## Layout

    src/          model, training loop, config loader, plots
    configs/      run configurations
    hpc/          SLURM scripts
    examples/     synthetic test case
    zb_inverse/   newer method
