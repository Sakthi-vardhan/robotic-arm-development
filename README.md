# 4-DOF 3D-Printed Robotic Arm

A student engineering project focused on the design, fabrication, assembly, and development of a four-degree-of-freedom robotic arm using 3D-printed mechanical components.

## Project Overview

The arm is built from more than 20 3D-printed components. This repository documents the mechanical design, MATLAB trajectory analysis, workspace study, motion planning, electronics, control implementation, and testing as the project develops.

> **Project status:** Prototype / development in progress. A 2D DXF drawing, approximate reconstructed 3D STEP model, and initial MATLAB plots are available. MATLAB source files and dimensionally verified assembly models are pending.

## Objectives

- Develop a functional four-degree-of-freedom robotic arm.
- Design and fabricate lightweight mechanical components using 3D printing.
- Compare stepwise, linear, and cubic joint trajectories.
- Analyze joint position and angular velocity.
- Estimate the theoretical reachable workspace.
- Integrate actuation, electronics, and a suitable control interface.
- Validate simulation results against the assembled physical arm.

## Simulation Results

### Joint trajectories
Base: 90°–120°; shoulder: 0°–20°. Linear and cubic profiles span 15 seconds.

![Joint trajectories](simulation/results/joint_trajectories.webp)

### Angular velocity
The cubic profile ramps smoothly compared with the abrupt stepwise profile.

![Joint angular velocity](simulation/results/joint_angular_velocity.webp)

### Theoretical reachable workspace
The plotted planar workspace has an approximate radius of 0.2 m.

![Reachable workspace](simulation/results/reachable_workspace.webp)

### Cubic trajectory animation
Final snapshot at 15 seconds.

![Cubic trajectory](simulation/results/cubic_trajectory.webp)

## CAD Design

- [2D DXF drawing](CAD/robotic_arm_design.dxf)
- [Reconstructed 3D STEP model](CAD/robotic_arm_approximate.step)

The STEP model is a photograph-based reconstruction with approximate dimensions, intended for CAD visualization. It can be imported into STEP-compatible CAD software such as FreeCAD, SolidWorks or Fusion. It is not an original dimensionally verified assembly or a manufacturing-ready design; mechanical fit and interference have not been validated.

A qualitative description of the visible results is available in [MATLAB Simulation Results](documentation/matlab-simulation-results.md). These are simulation results, not yet physical test measurements.

## Repository Structure

```text
robotic-arm-development/
├── CAD/
│   ├── robotic_arm_design.dxf
│   └── robotic_arm_approximate.step
├── simulation/
│   └── results/
│       ├── joint_trajectories.webp
│       ├── joint_angular_velocity.webp
│       ├── reachable_workspace.webp
│       └── cubic_trajectory.webp
├── documentation/
│   └── matlab-simulation-results.md
└── README.md
```

## Current Progress

- [x] Four-degree-of-freedom arm concept
- [x] 3D-printed mechanical components (20+ parts)
- [x] Initial MATLAB trajectory and workspace plots
- [ ] Add MATLAB source files and numerical data
- [x] Add 2D DXF drawing
- [x] Add approximate reconstructed 3D STEP model
- [ ] Add dimensionally verified CAD models and assembly documentation
- [ ] Complete mechanical assembly and validation
- [ ] Finalize actuator and controller integration
- [ ] Develop and test motion-control firmware
- [ ] Document wiring and power requirements
- [ ] Record repeatability and payload test results

## Hardware and Software

The exact actuator models, controller, power supply, end-effector, link dimensions, and software versions will be documented after they are confirmed.

## Getting Started

Explore the DXF drawing, import the STEP model into compatible CAD software, and review the simulation plots above. MATLAB source code, wiring diagrams, and physical test data will be added as they become available.

## Contributions

This is a student project repository. Suggestions, issues, and constructive feedback are welcome.

## License

A license has not yet been selected. Until one is added, all rights are reserved by the repository owner.
