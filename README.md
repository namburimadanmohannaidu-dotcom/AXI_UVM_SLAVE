# AXI Slave UVM Verification Environment

This project is a simple SystemVerilog/UVM-based verification environment for an AXI slave design. It demonstrates how to build a reusable testbench with agents, drivers, sequencers, sequences, a monitor, a scoreboard, coverage, and assertions.

## Overview

The codebase is organized to model a typical UVM verification flow for an AXI protocol slave. It includes:

- A DUT RTL model under the RTL folder
- An AXI interface definition for connecting testbench components to the design
- A package that includes all UVM components and transactions
- Assertions for protocol checking
- Coverage collection for functional coverage
- A complete UVM environment and test hierarchy

## Project Structure

- ASSERTIONS/ - Protocol and functional assertions
- COVERAGES/ - Coverage collectors
- INTERFACES/ - AXI interface definition
- PACKAGES/ - UVM package containing all testbench components
- RTL/ - Design under test (DUT)
- TEST BENCH/
  - AGENTS/ - Write and read agents
  - DRIVERS/ - Write and read drivers
  - SEQUENCERS/ - Write and read sequencers
  - SEQUENCES/ - Write and read sequences
  - TOP/ - Environment, monitor, scoreboard, test, and top module
  - TRANSACTIONS/ - Base and AXI read/write transaction classes

## Main Components

- axi_interface.sv: Defines the AXI interface used by the DUT and testbench.
- axi_packages.sv: Packages all UVM classes and includes the relevant source files.
- axi_design.sv: The RTL design being verified.
- axi_monitor.sv: Observes bus activity and forwards transactions.
- axi_scoreboard.sv: Checks expected vs actual behavior.
- axi_coverage.sv: Collects functional coverage information.
- axi_env.sv: Instantiates and connects the verification components.
- axi_test.sv: Defines the test scenario to run.
- axi_top.sv: Top-level testbench module that instantiates the DUT, interface, and runs the test.

## Purpose

This repository is intended as an educational and reference example of:

- Building a UVM testbench for an AXI slave
- Creating reusable verification components
- Driving transactions through UVM sequences and drivers
- Monitoring and checking protocol behavior
- Adding assertions and coverage to improve verification quality

## How to Use

1. Open the project in a SystemVerilog-capable simulator.
2. Compile and elaborate the top-level testbench file.
3. Run the simulation to execute the UVM test.
4. Observe waveform output and any scoreboard/assertion failures.

## Notes

This example is a beginner-friendly UVM framework and can be expanded with more complex sequences, error injection, and richer coverage models.
