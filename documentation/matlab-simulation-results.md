# MATLAB Simulation Results

This page records the results visible in the four screenshots supplied for the robotic-arm project on 9 December 2026. The original MATLAB source/model and numerical data have not yet been supplied, so the observations below are qualitative.

## 1. Joint trajectory comparison

The plots compare three trajectory profiles over a 15-second interval:

- **Stepwise**
- **Linear**
- **Cubic**

The visible joint-position plots cover:
- Base joint: approximately 90° to 120°.
- Shoulder joint: approximately 0° to 20°.

The stepwise profile reaches its target much earlier than the other two profiles. The linear profile changes at a near-constant rate, while the cubic profile follows a smooth curved progression between the displayed endpoints.

![Joint trajectories](../simulation/results/joint_trajectories.webp)

## 2. Joint angular velocity

The angular-velocity plots show the same three profile types:

- The stepwise profile contains sharp, short-duration velocity peaks (about 25°/s for the base and 50°/s for the shoulder in the displayed plots).
- The linear and cubic profiles show much lower, smoother velocity curves over the 15-second interval.
- The cubic curve ramps up and down smoothly in the displayed plots.

These plots suggest that the cubic profile provides smoother motion than the abrupt stepwise profile. Confirming peak velocity and acceleration requires the underlying MATLAB data.

![Joint angular velocity](../simulation/results/joint_angular_velocity.webp)

## 3. Theoretical reachable workspace

The displayed workspace plot shows a roughly circular, densely sampled region centered near the origin.

- Horizontal axis: X position (m), displayed from approximately -0.3 m to 0.3 m.
- Vertical axis: Y position (m), displayed from approximately -0.2 m to 0.2 m.
- The visible outer boundary is approximately 0.2 m from the center.

This is a theoretical plotted workspace, not a measured physical reach test.

![Reachable workspace](../simulation/results/reachable_workspace.webp)

## 4. Cubic-trajectory animation

The animation screenshot shows a two-link arm configuration and a red end-effector path labelled **Cubic Trajectory - Time: 15.00 s**. The plotted arm moves from a position near the origin through an intermediate configuration toward the upper-left region of the displayed coordinate frame.

![Cubic trajectory](../simulation/results/cubic_trajectory.webp)

## 5. Additional analyses shown in MATLAB figure tabs

The MATLAB window also shows tabs titled:
- Joint Accelerations
- End-Effector Paths
- Link-Length Sensitivity
- Payload Torque

Their numerical plots/results are not visible in the supplied screenshots and are therefore not interpreted here.

## Files still required

To make this section reproducible and technically complete, add:
- MATLAB scripts or live scripts used to generate the plots.
- The model/Simulink file, if applicable.
- Joint/link parameters and units.
- Exported numerical data or workspace variables.
- 3D CAD assembly models and actual assembly photographs. A [2D DXF drawing](../CAD/robotic_arm_design.dxf) and an [approximate reconstructed STEP model](../CAD/robotic_arm_approximate.step) are available; a dimensionally verified assembly is still pending.

## Interpretation note

The plots are simulation outputs. They should not be presented as experimentally validated performance until the physical arm has been assembled and tested.
