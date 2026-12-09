# 4-DOF 3D-Printed Robotic Arm

A student engineering project focused on the design, fabrication, assembly, and development of a four-degree-of-freedom robotic arm using 3D-printed mechanical components.

## Project Overview

The arm is built from more than 20 3D-printed components. This repository documents the mechanical design, MATLAB trajectory analysis, workspace study, motion planning, electronics, control implementation, and testing as the project develops.

> **Project status:** Prototype / development in progress. The CAD files and MATLAB source files are pending.

## Objectives

- Develop a functional four-degree-of-freedom robotic arm.
- Design and fabricate lightweight mechanical components using 3D printing.
- Compare stepwise, linear, and cubic joint trajectories.
- Analyze joint position and angular velocity.
- Estimate the theoretical reachable workspace.
- Integrate actuation, electronics, and a suitable control interface.
- Validate simulation results against the assembled physical arm.

## Simulation Results

Initial MATLAB plots have been shared for:
- Base and shoulder joint trajectories.
- Base and shoulder angular velocities.
- Theoretical reachable workspace.
- Cubic-trajectory robotic-arm animation.

A qualitative description of the visible results is available in [MATLAB Simulation Results](documentation/matlab-simulation-results.md). These are simulation results, not yet physical test measurements.

## Repository Structure

```text
robotic-arm-development/
├── CAD/              # Mechanical models and exported CAD files
├── firmware/         # Microcontroller and motion-control code
├── electronics/      # Wiring diagrams, schematics, and component notes
├── documentation/    # Design notes, simulation results, and test reports
├── media/            # Project photographs and demonstration videos
└── README.md
```

## Current Progress

- [x] Four-degree-of-freedom arm concept
- [x] 3D-printed mechanical components (20+ parts)
- [x] Initial MATLAB trajectory and workspace plots
- [ ] Add MATLAB source files and numerical data
- [ ] Add CAD models and assembly documentation
- [ ] Complete mechanical assembly and validation
- [ ] Finalize actuator and controller integration
- [ ] Develop and test motion-control firmware
- [ ] Document wiring and power requirements
- [ ] Record repeatability and payload test results

## Hardware and Software

The exact actuator models, controller, power supply, end-effector, link dimensions, and software versions will be documented after they are confirmed.

## Getting Started

The repository currently contains project documentation. CAD files, source code, wiring diagrams, and test data will be added as they become available.

## Contributions

This is a student project repository. Suggestions, issues, and constructive feedback are welcome.

## License

A license has not yet been selected. Until one is added, all rights are reserved by the repository owner.
