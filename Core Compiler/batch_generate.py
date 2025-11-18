#!/usr/bin/env python3

from sram_compiler import SRAMCompiler

# Common SRAM configurations to generate
configurations = [
    (4, 4, "tiny"),
    (8, 8, "small"), 
    (16, 16, "medium"),
    (32, 32, "large"),
    (64, 8, "wide"),
    (8, 64, "tall"),
    (64, 64, "1kb_memory"),
]

print("🚀 Batch Generating SRAM Configurations...\n")

for rows, cols, description in configurations:
    output_file = f"generated/sram_{rows}x{cols}_{description}.sp"
    
    compiler = SRAMCompiler(rows=rows, cols=cols)
    compiler.generate_spice_netlist(output_file)
    
    print(f"✅ {description:10} {rows:3d}x{cols:3d} = {rows*cols:4d} bits -> {output_file}")

print(f"\n🎉 Generated {len(configurations)} SRAM configurations!")
print("💡 All files saved in 'generated/' directory")
