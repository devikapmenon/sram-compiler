## SRAM Compiler Project - Technical Achievements

### Mini SRAM Compiler & Characterization Platform — Cadence Virtuoso, Python, LTspice
- Designed and simulated a 6T SRAM bitcell, sense amplifier, write driver, and periphery across PVT corners using SPICE with FinFET device models
- Built a Python-driven SRAM compiler that automatically generates array netlists (8×8 to 64×64), routes wordlines/bitlines, and stitches hierarchical macros
- Developed an automated characterization suite that executes SPICE runs for timing (77-249ps), power (0.1-0.18nW), and Monte Carlo variability, exporting consolidated reports
- Created professional web interface for interactive SRAM design and analysis using Streamlit
- Demonstrated compiler-driven design space exploration achieving optimal PPA trade-offs across process corners

### Key Metrics & Results:
- Achieved 77ps read access time in typical conditions
- Characterized ±13% access time variation through Monte Carlo analysis
- Optimized designs across TT/FF/SS corners (107ps to 249ps access time range)
- Automated complete characterization flow from netlist generation to professional reporting
- Built entirely with free open-source tools (Python, NGspice, Streamlit, Magic VLSI)
