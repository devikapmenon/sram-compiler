#!/usr/bin/env python3

import os
import subprocess
import pandas as pd

def display_project_status():
    """Display the current project status"""
    print("=" * 60)
    print("🛠️  SRAM COMPILER & CHARACTERIZATION SUITE")
    print("=" * 60)
    
    # Show generated SRAMs
    sram_files = [f for f in os.listdir('.') if f.startswith('sram_') and f.endswith('.sp')]
    print(f"\n📁 Generated SRAM Arrays: {len(sram_files)}")
    for file in sorted(sram_files)[-5:]:  # Show last 5
        print(f"   • {file}")
    
    # Show characterization results
    result_files = [f for f in os.listdir('.') if any(f.endswith(ext) for ext in ['.csv', '_summary.txt'])]
    print(f"\n📊 Characterization Results: {len(result_files)}")
    for file in sorted(result_files)[-3:]:
        print(f"   • {file}")
    
    # Show latest measurements
    csv_files = [f for f in os.listdir('.') if f.endswith('_measurements.csv')]
    if csv_files:
        latest_csv = sorted(csv_files)[-1]
        print(f"\n📈 Latest Measurements ({latest_csv}):")
        try:
            df = pd.read_csv(latest_csv)
            print(df.to_string(index=False))
        except:
            print("   (Could not display measurements)")
    
    print("\n" + "=" * 60)
    print("🎯 AVAILABLE COMMANDS:")
    print("=" * 60)
    print("1. Generate SRAM:    python3 advanced_compiler.py --rows 16 --cols 16")
    print("2. Characterize:     python3 characterize.py")
    print("3. Batch Generate:   python3 batch_generate.py")
    print("4. Full Suite:       python3 full_characterization.py")
    print("5. Launch Web GUI:   streamlit run sram_gui.py")
    print("\n💡 Tip: The core functionality is working! PVT corners can be refined later.")

if __name__ == "__main__":
    display_project_status()
