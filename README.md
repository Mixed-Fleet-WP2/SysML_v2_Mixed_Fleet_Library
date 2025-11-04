# SysML v2 Library — Mixed Fleet & Robotics Components

## Overview

This repository provides a SysML v2 library for modeling mixed-fleet container handling and robotics domains. It is intended as a reusable collection of structural building blocks, action/service definitions, constraints, and verification patterns that you can import and specialize in your own SysML v2 models.

The library focuses on two primary semantic spaces that enable reusability:

- Structural elements (types, data shapes, and specialization hierarchies)
- Actions space (reusable action signatures, constraints, and common behaviors)

While the repository contains example workflows and verification cases for a container terminal use case, the components are written to be general-purpose and extensible for robotics, logistics, and automation domains.

## Quick summary of what's included

- `StructuralElements.sysml` — core type library: vehicles, robotic parts (joints, links, end-effectors), sensors, environment, containers, and common data types (coordinates, dimensions, limits, enums).
- `ActionsSpace.sysml` — reusable action definitions and service signatures for vehicle and robot behaviors (movement, load/unload, inspection, navigation, diagnostics, coordination).
- `RequirementsSpace.sysml` — reusable constraints and abstract requirements that link environment, safety and service preconditions.
- `Verifications.sysml` — verification case patterns that reference requirements and compute pass/fail verdicts.
- `MixedFleet.sysml` — example orchestration workflows that show how to compose actions into higher-level processes.

## Design goals — reusability and extensibility

This library is designed with reuse as the primary goal. Key patterns used:

- Specialization hierarchies: define abstract base types (e.g., `Vehicle`) then specialize them (`GroundVehicle`, `AerialVehicle`, `ManipulatorRobot`, `AGV`, `Forklift`, `UAV`, etc.). Consumers extend these specializations to add domain-specific attributes.

- Action signatures and inheritance: define atomic action operations (`S_Unload`, `S_Move`, `R_MoveJoint`, `R_Grasp`, etc.) with well-defined inputs/outputs and safety preconditions. New actions should specialize existing ones to preserve compatibility.

- Constraint reuse: place common checks (operational environment, payload limits, valid destinations) into `RequirementsSpace.sysml` as named `constraint`s and `require` blocks so they can be reused across requirements and actions.

- Data-shape standardization: centralize coordinate, dimension, unit (ISQ) and limit types so models use consistent units and structures.

- Verification patterns: provide a template for verification cases that bind subjects, call `verify <requirement>`, compute verdicts using `PassIf(...)`, and return a `VerdictKind`. Reuse this template for domain-specific tests.

## How to reuse this library (recommended steps)

1. Import the library packages you need in your model:

	- `private import StructuralElements::*;`
	- `private import ActionsSpace::*;`

2. Extend structural types:

	- Specialize `Vehicle` or `ManipulatorRobot` for your platform and add attributes unique to your system (sensors, payloads, control modes).
	- Reuse `Coordinate`, `Dimensions`, `JointLimits`, and `InertiaMatrix` for consistent data shapes.

3. Reuse and specialize actions:

	- Reference existing action definitions when writing behavior. For simple reuse, call the action directly in `MixedFleet.sysml` style orchestration.
	- To change behavior signature or add platform-specific parameters, define a new action that `specializes` the existing action so existing tool chains still recognize the core contract.

4. Use constraints and requirements:

	- Attach `require` blocks that reference the library constraints (e.g., `environmentIsOperational`, `speedWithinLimit`) to ensure consistent checks.
	- Compose higher-level requirements by specializing the library requirement templates.

5. Create verification cases by following the library pattern:

	- Bind `subject` and `item` elements
	- `verify <requirement>;` inside an `objective`
	- Create an `evaluateData` action that computes a `verdict : VerdictKind = PassIf(...)`
	- Return the verdict from the verification

## Practical tips and examples

- If you only need structural definitions (types and enums), import `StructuralElements.sysml` and extend the relevant parts. This is the lightest-weight reuse option.

- For behavioral reuse across tools or teams, keep action signatures stable: prefer specialization over copy/paste so tools and tests that reference the original action keep working.

- Keep constraints small and focused (single responsibility). Small reusable constraints compose better into complex requirement definitions.

## Examples of typical reuse scenarios

- Add a new robot type that specializes `ManipulatorRobot` and add a `calibrationDate` attribute.
- Create a new action `S_PrecisePlace` that specializes `S_Load` and adds a `precisionTolerance` input.
- Implement a verification case that reuses `R_Move_Container` but binds a different subject to represent a new automated transport.



