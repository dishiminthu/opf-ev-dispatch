# OPF + EV Charging Dispatch for Distribution Networks

MATLAB implementation of a two-stage optimization framework for distribution network optimal power flow (OPF) with coordinated electric vehicle (EV) charging and discharging dispatch.

## What this does

The framework solves a two-stage problem:

1. **Day-ahead OPF** — determines generator setpoints, PV output, and aggregate EV charge/discharge power for each time slot, subject to network power flow constraints and voltage limits.
2. **Real-time dispatch** — decomposes the aggregate EV schedule down to individual vehicles using precomputed *dispatch areas* (feasible energy envelopes per EV cluster).

EV uncertainty is handled by clustering historical trip data (arrival time, parking duration, initial SoC) with k-means and computing an inner approximation of the joint feasible region for each cluster.

Two test systems are included:

| System | Buses | Folder |
|--------|-------|--------|
| IEEE 33-bus | 33 | root |
| 141-bus | 141 | `opf141/` |

## Requirements

- MATLAB R2020a or later
- [YALMIP](https://yalmip.github.io/) (optimization modelling layer)
- A YALMIP-compatible LP/SOCP solver — [Gurobi](https://www.gurobi.com/), [CPLEX](https://www.ibm.com/products/ilog-cplex-optimization-studio), or [MOSEK](https://www.mosek.com/)

## Quick start

```matlab
% Step 1 – generate EV scenario data
run('datagenerate.m')          % reads raw trip data, clusters with k-means, saves csf struct

% Step 2 – run day-ahead OPF (33-bus, 100 % EV penetration)
run('opf_topology.m')          % saves resultOPF_100%.mat

% Step 3 – real-time dispatch
load('resultOPF_100%.mat')
load('csfinal_100%.mat')
run('disopf.m')                % saves disre_100%2.mat

% Step 4 – plot results
run('drawdis.m')
run('draw_area.m')
```

For the 141-bus system use the same sequence inside `opf141/`.

## Key files

| File | Purpose |
|------|---------|
| `datagenerate.m` | Parse raw EV trip data, cluster with k-means, build scenario set |
| `opf_topology.m` | Day-ahead OPF with topology flexibility (YALMIP/SOCP) |
| `opfDA.m` | Day-ahead OPF — deterministic version |
| `disopf.m` | Real-time dispatch decomposition |
| `generateinner.m` | Inner approximation of EV dispatch area |
| `cal_dispatcharea.m` | Compute aggregate dispatch area for each cluster |
| `sys_33.m` | IEEE 33-bus network parameters |
| `simplecase.m` | Lightweight single-bus test case |
| `draw_area.m` | Visualise dispatch areas |

## License

MIT
