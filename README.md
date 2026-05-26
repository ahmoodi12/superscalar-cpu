# Superscalar CPU (Logisim Evolution)

A custom superscalar CPU designed in Logisim Evolution.

This project is an experimental dual-issue/in-order processor focused on exploring:
- superscalar execution
- pipelining
- instruction scheduling
- register forwarding
- hazard handling
- custom ISA design

Some parts of this CPU were adapted (mainly the I/O) from my earlier "OS CPU" project, which can be found in another repository.  
This project builds on many of the same concepts and components, but extends the architecture into a superscalar design capable of issuing multiple instructions per cycle.

## Current Status

The CPU is **mostly implemented**, but currently **not fully functional**.

Most major systems are present, including:
- instruction fetch/decode
- pipelining
- ALU operations
- register file
- branching logic
- dual-issue structure
- memory operations

However, the CPU still contains bugs and stability issues that prevent it from running reliably.  
The project is currently in a partially completed/debugging state.

## Goals

The main goals of this project were:
- learning CPU architecture
- experimenting with superscalar execution
- designing a larger and more realistic processor
- understanding pipeline hazards and scheduling
- building complex digital systems entirely in Logisim Evolution

## Notes

This was primarily a learning and experimentation project, so some parts of the design may be messy, overcomplicated, or unfinished.

The repository is being published mainly for:
- documentation
- archiving
- showcasing the project
- helping others interested in CPU design

## Tools Used

- Logisim Evolution

## Related Project

- OS CPU repository (earlier non-superscalar architecture)

## Screenshots
this is the adapted part from the earlier os cpu
<img width="2003" height="1334" alt="image" src="https://github.com/user-attachments/assets/7278a91c-8cd6-4822-9a09-b67c28903699" />



this is that actual cpu
<img width="1597" height="1475" alt="image" src="https://github.com/user-attachments/assets/bb8e1abc-4bb1-40d6-b2f9-03335c5ac17b" />

