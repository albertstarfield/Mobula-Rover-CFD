---
marp: true
paginate: true
---

<style>
:root {
    font-size: 20px;
}
td {
    width: 1000px;
}
table {
    width: 100%;
}
img {
    display: block;
    margin-left: auto;
    margin-right: auto;
    width: 60%;
}
</style>

# simpleFoam : MantaGryphenAircraft tutorial

- Case: /Users/albertstarfield/Documents/misc/GryphenWings/mk1/SimulationCFDAnalysis/MantaGryphenAircraft
- Submission: 12:37:22 on Aug 14 2025
- Report time: 12:40:55 on Aug 14 2025

---

## Run information

| Property       | Value              |
|----------------|--------------------|
| Host           | 192.168.1.8        |
| Processors     | 10      |
| Time steps     | 600  |
| Initial deltaT | 1 |
| Current deltaT | 1 |
| Execution time | {{EXECUTIONTIME}}  |

---

## OpenFOAM information

| Property       | Value              |
|----------------|--------------------|
| Version        | v2506     |
| API            | 2506         |
| Patch          | 0       |
| Build          | _615aae61d7-20250627       |
| Architecture   | LSB;label=32;scalar=64  |

---

## Mesh statistics

| Property          | Value                |
|-------------------|----------------------|
| Bounds            | (-10 -15 -15)(30 15 15) |
| Number of cells   | 279380   |
| Number of faces   | 913716   |
| Number of points  | 359879  |
| Number of patches | 4 |

---

## Linear solvers

| Property | Value          | tolerance(rel)   | Tolerance(abs)      |
|----------|----------------|------------------|---------------------|
| p        | `GAMG` | 1e-07 | 0.01 |
| U        | `smoothSolver` | 1e-08 | 0.1 |

---

## Numerical scehemes

The chosen divergence schemes comprised:

~~~
divSchemes
{
    default         none;
    div(phi,U)      bounded Gauss linearUpwindV grad(U);
    turbulence      bounded Gauss upwind;
    div(phi,k)      bounded Gauss upwind;
    div(phi,omega)  bounded Gauss upwind;
    div((nuEff*dev2(T(grad(U))))) Gauss linear;
}

~~~

---

## Graphs

Residuals

![](/Users/albertstarfield/Documents/misc/GryphenWings/mk1/SimulationCFDAnalysis/MantaGryphenAircraft/postProcessing/residualGraph1/600/residualGraph1.svg)

---

## Results

Forces

![](/Users/albertstarfield/Documents/misc/GryphenWings/mk1/SimulationCFDAnalysis/MantaGryphenAircraft/postProcessing/forceCoeffsGraph1/600/forceCoeffsGraph1.svg)

---

Made using Open&nabla;FOAM v2412 from https://openfoam.com

