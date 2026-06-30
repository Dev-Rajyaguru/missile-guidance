# Impact Time Control Guidance (ITCG) for Anti-Ship Missiles

[![MATLAB](https://img.shields.io/badge/MATLAB-Simulation-blue.svg)](https://www.mathworks.com/products/matlab.html)

A 3DOF MATLAB simulation implementing terminal guidance laws that control both the intercept trajectory and the exact time of impact.

## Objectives
* **Analytical Formulation:** Derive a closed-form solution for an Impact-Time-Control Guidance (ITCG) law—yielding commanded lateral acceleration—based on optimal control theory.
* **Performance Analysis:** Compare the kinematic performance and control effort of ITCG against classical Proportional Navigation Guidance (PNG).
* **Tactical Application:** Demonstrate the tactical advantage of ITCG for synchronized salvo attacks against slow-moving naval surface targets.

## How to Run

**Zero setup required.** All MATLAB scripts are located in the root directory. 
1. Clone or download this repository.
2. Open MATLAB and navigate to the folder.
3. Open and run any of the `MAIN_` scripts below.

### Executable Studies

| Main Script | Description |
| :--- | :--- |
| `MAIN_ITCG.m` | **Core Algorithm:** A standalone study on the characteristics of ITCG, generating all fundamental performance plots. |
| `MAIN_Comparison_Study.m` | **ITCG vs. PNG:** A one-to-one benchmark comparing both guidance laws, outputting plots to assess relative control effort and trajectory. |
| `MAIN_Salvo_ITCG.m` | **Dynamic Salvo Animation:** Animates a synchronized 4-missile salvo attack on a target using pure ITCG, featuring a real-time time-to-impact indicator for each missile. |
| `MAIN_Salvo_Comparison.m` | **Static Salvo Analysis:** Generates a static plot comparing the final engagement geometry of an ITCG salvo versus a PNG salvo. |

*(Note: Files such as `3D_Salvo_Animation.m`, `SalvoAnimation.m`, and `ShipSalvoAttackAnimation.m` are supporting visualization utilities called automatically by the main scripts. You do not need to run them directly.)*

## Results

*The simulations demonstrate that ITCG successfully synchronizes arrival times, whereas standard PNG results in staggered impacts.*

| Trajectory Comparison (ITCG vs PNG) | 4-Missile Salvo Attack (ITCG) |
| :---: | :---: |
| <img src="figures/trajectory_comparison.png" width="400"> | <img src="figures/salvo_attack.png" width="400"> |
| *Figure 1: Trajectory comparison showing the curved path of ITCG to delay impact.* | *Figure 2: Synchronized 4-missile impact achieved via ITCG.* |

## Documentation & References
* The original reference paper detailing the optimal control derivation and the project presentation can be found in the `docs/` folder.