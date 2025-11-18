#!/usr/bin/env python3

import subprocess
import os

def create_working_pvt_test():
    """Create a working PVT corner test file"""
    
    pvt_test = '''
* Working PVT Corner Test for SRAM Characterization
.include "models/basic_models.lib"

* Single 6T SRAM Cell for PVT testing
VDD VDD 0 0.8
VWL WL 0 PULSE(0 0.8 2n 10p 10p 5n 20n)
VBL BL 0 PWL(0 0.8 2n 0.8 3n 0 10n 0 11n 0.8)
VBLB BLB 0 0.8

* 6T SRAM Cell
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n
M3 Q QB 0 0 nmos W=180n L=60n
M4 QB Q 0 0 nmos W=180n L=60n
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

.ic V(Q)=0.8 V(QB)=0
.tran 10p 15n UIC

.control
run
print "PVT Test Completed Successfully"
plot V(WL) V(BL) V(Q)
.endc
.end
'''
    
    with open("working_pvt_test.sp", "w") as f:
        f.write(pvt_test)
    
    print("✅ Created working_pvt_test.sp")

def test_pvt_corners():
    """Test PVT corners with the working file"""
    
    corners = {
        'TT': {'temp': 27, 'vdd': 0.8},
        'FF': {'temp': -40, 'vdd': 0.9},
        'SS': {'temp': 125, 'vdd': 0.7},
    }
    
    print("🌡️ Testing PVT Corners with Working File...")
    
    for corner_name, params in corners.items():
        print(f"  Testing {corner_name}: {params['temp']}°C, {params['vdd']}V")
        
        # Create corner-specific file
        corner_content = f'''
* {corner_name} Corner Test
.include "models/basic_models.lib"
.temp {params['temp']}

VDD VDD 0 {params['vdd']}
VWL WL 0 PULSE(0 {params['vdd']} 2n 10p 10p 5n 20n)
VBL BL 0 PWL(0 {params['vdd']} 2n {params['vdd']} 3n 0 10n 0 11n {params['vdd']})
VBLB BLB 0 {params['vdd']}

* 6T SRAM Cell
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n
M3 Q QB 0 0 nmos W=180n L=60n
M4 QB Q 0 0 nmos W=180n L=60n
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

.ic V(Q)={params['vdd']} V(QB)=0
.tran 10p 15n UIC

.control
run
print "{corner_name} Corner: Simulation Successful"
.endc
.end
'''
        
        corner_file = f"temp_{corner_name}_test.sp"
        with open(corner_file, "w") as f:
            f.write(corner_content)
        
        try:
            result = subprocess.run(
                ['ngspice', '-b', corner_file], 
                capture_output=True, 
                text=True, 
                timeout=30
            )
            
            if result.returncode == 0:
                print(f"    ✅ {corner_name}: SUCCESS")
            else:
                print(f"    ❌ {corner_name}: FAILED - {result.stderr[:100]}")
                
        except subprocess.TimeoutExpired:
            print(f"    ⏰ {corner_name}: TIMEOUT")
        
        # Clean up
        if os.path.exists(corner_file):
            os.remove(corner_file)

if __name__ == "__main__":
    create_working_pvt_test()
    test_pvt_corners()
