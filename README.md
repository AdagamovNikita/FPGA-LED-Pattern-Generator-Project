<img width="1280" height="833" alt="image" src="https://github.com/user-attachments/assets/149e0018-71d8-439a-9bfd-26af7b048445" />

# FPGA LED Pattern Generator

This repository contains an FPGA project that implements an LED pattern generator for the Nexys A7 100T development board. The design features a clock divider and uses switch inputs to control both the speed and the pattern displayed on the 16 onboard LEDs.

## Resources

- **Documentation**: [Project Description & Schematic (PDF)](./FPGA%20LED%20Project.pdf)
- **Demonstration**: [Project Video](./my_project_FPGA.mp4)

The top-level module binds to the board's 100MHz clock and maps the outputs directly to the LEDs according to the provided `.xdc` constraints file.
