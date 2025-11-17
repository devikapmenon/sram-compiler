#!/usr/bin/env python3

def create_simple_sram_test():
    """Create a simple SRAM test for characterization"""
    
    netlist = '''
* Simple SRAM Test for Characterization
* Single 6T bitcell with basic peripherals

.include "models/basic_models.lib"

* 6T SRAM Bitcell Definition
.SUBCKT sram_6t BL BLB WL VDD GND Q QB
* PMOS Pull-up (weak)
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n

* NMOS Pull-down (strong)  
M3 Q QB GND GND nmos W=180n L=60n
M4 QB Q GND GND nmos W=180n L=60n

* NMOS Access transistors
M5 BL WL Q GND nmos W=120n L=60n
M6 BLB WL QB GND nmos W=120n L=60n
.ENDS sram_6t

* Supply
VDD VDD 0 0.8

* Wordline - activates for read/write
VWL WL 0 PULSE(0 0.8 2n 10p 10p 5n 20n)

* Bitlines - simulate write operation
VBL BL 0 PWL(0 0.8 2n 0.8 3n 0 10n 0 11n 0.8)
VBLB BLB 0 0.8

* Single SRAM Bitcell
Xcell1 BL BLB WL VDD 0 Q QB sram_6t

* Initial condition
.ic V(Q)=0.8 V(QB)=0

* Analysis
.tran 10p 15n UIC

* Measurements
.measure tran read_delay TRIG V(WL) VAL=0.4 RISE=1 TARG V(BL) VAL=0.75 FALL=1

.control
run
print read_delay
plot V(WL) V(BL) V(BLB) V(Q) V(QB)
.endc

.end
'''
    
    with open("simple_sram_test.sp", "w") as f:
        f.write(netlist)
    
    print("✅ Created simple_sram_test.sp for characterization")

if __name__ == "__main__":
    create_simple_sram_test()
