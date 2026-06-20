# Memory Management Unit (MMU) Design using Verilog HDL

## Overview

This project implements a simplified industry-inspired Memory Management Unit (MMU) using Verilog HDL. The MMU performs virtual-to-physical address translation using a Translation Lookaside Buffer (TLB), page table lookup mechanism, permission checking, and page fault handling.

The project demonstrates key computer architecture and VLSI concepts used in modern processors and operating systems.

---

## Features

* Virtual to Physical Address Translation
* Translation Lookaside Buffer (TLB)
* Address Space Identifier (ASID) Support
* Page Table Lookup
* Page Table Walker (PTW)
* Read/Write Permission Checking
* Protection Fault Generation
* Page Fault Generation
* Verilog RTL Implementation
* GTKWave Verification
* Simulation Ready Design

---

## MMU Architecture

Virtual Address → VPN Extraction → TLB Lookup → Page Table Walker → Page Table → Permission Checker → Physical Address

---

## Modules

### mmu_top.v

Top-level MMU module integrating all submodules.

### tlb.v

Stores recently translated VPN-to-PFN mappings for faster translation.

### page_table.v

Contains page table entries with permissions and frame mappings.

### permission_checker.v

Verifies read and write access permissions.

### ptw.v

Performs page table walk when TLB misses occur.

---

## Address Format

### Virtual Address

31:12 → Virtual Page Number (VPN)

11:0 → Page Offset

### Physical Address

31:12 → Physical Frame Number (PFN)

11:0 → Offset

---

## Fault Conditions

### Page Fault

Occurs when no valid mapping exists.

### Protection Fault

Occurs when access permissions are violated.

---

## Simulation

Compile:

iverilog -o mmu rtl/*.v tb/tb_mmu.v

Run:

vvp mmu

Generate Waveform:

gtkwave mmu.vcd

---

## Verification Scenarios

* Valid Translation
* TLB Hit
* TLB Miss
* Protection Fault
* Page Fault

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* VS Code

---

## Learning Outcomes

* Memory Management Concepts
* Virtual Memory Architecture
* TLB Design
* Page Table Structures
* RTL Design
* Functional Verification
* Waveform Analysis

---

## Future Improvements

* Multi-Level Page Tables
* LRU Replacement Policy
* Set-Associative TLB
* AXI-Based Page Table Walker
* FPGA Implementation
* RISC-V Integration

---

## Author

Kishor Kumar L

BE CSE (AI & ML)

AMC Engineering College
