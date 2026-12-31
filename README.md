# Phonk Chess Automation Hub

## Overview
This project provides a lightweight, modular automation hub for the Phonk Chess experience in Roblox. It includes:
- A modern, dark-themed GUI with draggable windows and touch-friendly controls.
- Auto-Play, Auto-Farm, and Auto-Roll modules for seamless gameplay.
- Mobile-optimized performance and configuration persistence.

## Installation
1. Download the ZIP file containing all project files.
2. In Roblox Studio, create a new place or open an existing one.
3. Add a **Script** named `Main` inside the `Workspace` hierarchy.
4. Paste the content of `main.lua` into this Script.
5. Create a folder structure as described in the project hierarchy and copy the corresponding files into each folder.
6. Run the place. The GUI should appear and all modules should load automatically.

## Configuration
Adjust settings in `config.lua`. You can change autoplay depth, autofarm start time, autoroll limits, and mobile scaling.

## Documentation
- `main.lua` orchestrates the system.
- `gui.lua` builds the interface.
- `modules/` contains the core functionality.
- `optimization/` contains mobile and performance tweaks.
- `utilities/` contains helper functions for logging and settings.

Feel free to extend or modify any module as needed.