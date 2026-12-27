# ISO 8608 road profile data for quarter-car suspension simulation (MATLAB, Simulink, CSV)

ISO 8608 road profile, step input and double-bump input for quarter-, half- and full-vehicle simulations, as CSV data and MATLAB functions.

![Road inputs](figures/road_inputs.png)

## Used in

These are the ISO road, step and bump inputs used in the following paper:

> İ. Şenaslan and B. Bilgiç, "Adaptive control for vehicle model using velocity PID and fuzzy-based delayed resonator for enhanced suspension performance," *International Journal of Crashworthiness*, vol. 31, no. 5, pp. 562–572, 2026. https://doi.org/10.1080/13588265.2026.2716497

If you use these inputs in your work, please cite this paper.

The dataset is archived on Zenodo: [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25680055.svg)](https://doi.org/10.5281/zenodo.25680055)

## Files

| File | Content |
|---|---|
| `data/iso8608_road_profile.csv` | Original ISO road profile, 7500 samples, 30 s |
| `data/step_profile.csv` | Step input, 1 ms sampling, 10 s |
| `data/bump_profile.csv` | Bump input, 1 ms sampling, 10 s |
| `matlab/iso_road_profile.m` | Loads the ISO profile, or one roughness part of it |
| `matlab/step_profile.m` | Step input as a function of time |
| `matlab/bump_profile.m` | Bump input as a function of time |
| `matlab/generate_iso_road.m` | Generates a new random road with the same method |
| `matlab/example_inputs.m` | Loads and plots all inputs |

CSV columns are `time_s` (s) and `x0_m` (road displacement, m).

## Usage

MATLAB (run from the `matlab` folder):

```matlab
road = iso_road_profile();        % [t, x0], full 30 s
bc   = iso_road_profile('BC');    % only the B-C part, 10 s

t    = (0:0.001:10)';
step_in = [t, step_profile(t)];
bump = [t, bump_profile(t)];
```

In Simulink, use `road`, `step_in` or `bump` as the data of a **From Workspace** block. For the step you can also use a **Step** block with step time 1 and final value 0.05.

Python:

```python
import numpy as np
t, x0 = np.loadtxt("data/iso8608_road_profile.csv", delimiter=",", skiprows=1, unpack=True)
```

## ISO 8608 road

The profile is a sum of harmonics with random phases:

$$h(x)=\sum_i A_i\cos(2\pi n_i x+\varphi_i),\qquad A_i=\sqrt{\Delta n}\cdot 2^k\cdot 10^{-3}\cdot\frac{n_0}{n_i},\qquad n_0=0.1\ \text{cycles/m}$$

| Time | Part | k | Gd(n0) |
|---|---|---|---|
| 0–10 s | A-B | 3 | 32 × 10⁻⁶ m³ |
| 10–20 s | B-C | 4 | 128 × 10⁻⁶ m³ |
| 20–30 s | C-D | 5 | 512 × 10⁻⁶ m³ |

The method follows Agostinacchio et al. (2014), https://doi.org/10.1007/s12544-013-0127-8. The original profile was generated with a MATLAB script of this method shared on MATLAB Central. The random seed was not stored, so the CSV file is the only exact record of the road used in the paper.

Each part is 250 m long, sampled every 0.1 m, at a vehicle speed of 25 m/s (90 km/h). The time step is 30/7499 ≈ 0.0040 s.

Notes:

- The three parts use the same random phases, so the B-C and C-D parts are exactly 2 and 4 times the A-B part. They are not independent road samples. Use `generate_iso_road.m` with different seeds if you need independent roads.
- The profile starts at 0.0107 m, not zero, and jumps by 0.011 m at 10 s and 0.023 m at 20 s, where the parts are joined.
- `generate_iso_road.m` stops at the Nyquist frequency (5 cycles/m by default) and does not recreate the original profile. Use the CSV file to reproduce the paper.

## Step

The road displacement is 0 for t < 1 s and 0.05 m for t ≥ 1 s.

## Bump

Each bump has the form

$$x_0(t)=\frac{h}{2}\left[1-\cos\frac{2\pi(t-t_0)}{T}\right],\qquad t_0\le t\le t_0+T$$

and the road is flat elsewhere.

| Bump | h (m) | t0 (s) | T (s) |
|---|---|---|---|
| 1 | 0.035 | 1.05 | 0.35 |
| 2 | 0.025 | 6.00 | 0.25 |

## License

MIT, see [LICENSE](LICENSE).
