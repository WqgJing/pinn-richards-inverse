# zb_inverse

Water table depth from the surface flux and one near-surface soil moisture sensor.

The water table is the lower boundary of the 1-D Richards equation (h = 0 at z = zb(t)), and zb(t) is a cubic B-spline with 5-day knots. The equation is solved in the coordinate ξ = z / zb(t). A small ensemble of networks learns the solution h(ξ, t) for any spline from the PDE residual and the surface flux condition alone, so the networks never see soil moisture data. The spline coefficients are then fitted to the sensor by Levenberg-Marquardt through the trained networks.

The finite-element solver is used only to make synthetic cases, to calibrate the soil on a period with a known water table, and to check results.

    src/zbinv/   model, physics, spline, training and inversion, site data reader
    scripts/     entry points (param_train.py, param_invert.py, make_real.py, calibrate_soil.py) and plots
    hpc/         SLURM scripts and drivers
    configs/     synthetic cases, site windows and network settings
    tests/       unit tests

Sign convention: q_surf = E_soil + Q_s - P (m/s), positive upward. Transpiration is a sink in the root zone.

Results on AmeriFlux sites will be in the corresponding paper.
