# Electromagnetic Field Visualization in Guided-Wave Structures

![Electromagnetic Field Visualization](assets/banner.png)

**Fields and Waves · Sharif University of Technology · Bonus Project**

## Overview

This MATLAB project provides an analytical visualization toolbox for electric and magnetic fields in four guided-wave structures:

1. Parallel-plate waveguide
2. Rectangular metallic waveguide
3. Circular metallic waveguide
4. Step-index optical fiber

The toolbox evaluates representative TE, TM, and LP modes and presents their field patterns through a consistent set of spatial and time-dependent visualizations.

## Supported structures and representative modes

| Structure | Representative modes in the report |
|---|---|
| Parallel-plate waveguide | TE₁, TM₁ |
| Rectangular waveguide | TE₁₀, TM₁₁ |
| Circular waveguide | TE₁₁, TM₀₁ |
| Step-index optical fiber | LP₀₁, LP₁₁ |

The metallic waveguide models use the corresponding TE/TM mode equations. The optical-fiber model uses the weakly-guiding LP-mode approximation, with the core/cladding field profile obtained from Bessel and modified-Bessel functions.

## Visualization capabilities

Each supported mode can be viewed in six complementary ways:

| View | Purpose |
|---|---|
| 3D surface | Field-magnitude surface |
| 2D heatmap | Top-down field-magnitude map |
| Filled contour | Contour representation of the field |
| Vector field | Transverse electric or magnetic field vectors |
| Streamlines | Field-line structure of the transverse vector field |
| Space-time animation | Propagating-wave visualization exported as a GIF |

## Example results

### Parallel-plate waveguide — TE₁

![Parallel-plate TE1](assets/parallel_plate_te1.png)

### Rectangular waveguide — TE₁₀

![Rectangular TE10](assets/rectangular_te10.png)

### Circular waveguide — TE₁₁

![Circular TE11](assets/circular_te11.png)

### Step-index optical fiber — LP₀₁

![Fiber LP01](assets/fiber_lp01.png)

The report also compares the LP₀₁ and LP₁₁ fiber modes and summarizes cutoff and dispersion behavior across the four structures.

![Cross-structure comparison](assets/cross_structure_comparison.png)

## Implementation notes

- **Parallel-plate:** analytical TE/TM field expressions with cutoff wavenumber \(k_c=n\pi/a\).
- **Rectangular:** TE\(_{mn}\)/TM\(_{mn}\) fields over an \(a\times b\) cross-section.
- **Circular:** cylindrical-coordinate field expressions using zeros of \(J_m(x)\) and \(J'_m(x)\).
- **Optical fiber:** scalar weak-guidance LP modes for a step-index core/cladding profile.
- **Utilities:** shared plotting functions, geometry outlines, color themes, Bessel-root helpers, streamline/vector plotting, and GIF generation.

Modes below cutoff produce a MATLAB warning. The transverse field pattern can still be plotted, but the mode does not represent a traveling wave at that operating frequency.

## How to run

1. Open MATLAB.
2. Change the working directory to the `matlab/` folder.
3. Run:

```matlab
Main
```

4. Select a waveguide family, the TE/TM or LP family, and the desired plot type.
5. To change dimensions, operating frequency, or mode indices, edit the parameter values near the top of the relevant leaf script (for example, `Rectangular/REC_TE_Surface.m`).

The animation scripts export space-time visualizations as GIF files.

The supplied `Main.m` also contains a dormant call to `Fiber_HE11()`, but no `Fiber_HE11.m` helper was included in the uploaded source archive. The visible menu lists the bundled LP-mode workflow; use that listed option for optical-fiber plots.

## Repository structure

```text
electromagnetic-field-visualization/
├── README.md
├── assets/
│   ├── banner.png
│   ├── parallel_plate_te1.png
│   ├── rectangular_te10.png
│   ├── circular_te11.png
│   ├── fiber_lp01.png
│   ├── fiber_lp11.png
│   └── cross_structure_comparison.png
├── docs/
│   └── Fields_and_Waves_Project_Report.pdf
└── matlab/
    ├── Main.m
    ├── ParallelPlate/
    ├── Rectangular/
    ├── Circular/
    ├── Fiber/
    └── Utility/
```

## Tools and methods

- MATLAB
- Time-harmonic Maxwell equations
- TE/TM waveguide mode analysis
- Bessel-function eigenvalue calculations
- LP-mode approximation for optical fibers
- 2D/3D scientific visualization and GIF animation

---

*The bundled report copy has the student-number identifier redacted. The figures shown above are extracted from the supplied project report; the MATLAB source files are included in `matlab/`.*
