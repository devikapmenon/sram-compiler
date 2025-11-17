* FINAL SRAM Test - Read/Write Operations with Proper Analysis
* This demonstrates the complete SRAM functionality

.include "../models/basic_models.lib"

* Supply Voltage
VDD VDD 0 0.8

* Wordline - Controls access to the cell
* Format: PULSE(Vlow Vhigh Tdelay Trise Tfall Tpulse Tperiod)
VWL WL 0 PULSE(0 0.8 5n 10p 10p 10n 30n)

* Bitlines - Simulate write '1' then write '0' operations
* BL: Write '1' (drive low) then write '0' (keep high)
VBL BL 0 PWL(0 0.8 5n 0.8 6n 0 15n 0 16n 0.8 25n 0.8)

* BLB: Complementary - Write '1' (keep high) then write '0' (drive low)  
VBLB BLB 0 PWL(0 0.8 15n 0.8 16n 0.8 25n 0.8 26n 0 35n 0)

* 6T SRAM Cell - Core memory element
* PMOS Pull-up transistors (weaker)
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n

* NMOS Pull-down transistors (stronger)
M3 Q QB 0 0 nmos W=180n L=60n
M4 QB Q 0 0 nmos W=180n L=60n

* NMOS Access transistors
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

* Initial condition - Start with storing '0' (Q=0, QB=1)
.ic V(Q)=0 V(QB)=0.8

* Analysis: Transient analysis with initial conditions
.tran 10p 35n UIC

.control
run

* Display key measurements
print V(Q) V(QB) at 4n   label "Before WL - Holding data"
print V(Q) V(QB) at 10n  label "During Write '1'"  
print V(Q) V(QB) at 20n  label "During Write '0'"
print V(Q) V(QB) at 34n  label "Final state"

* Plot all signals for visualization
plot V(WL) title "Wordline (Access Control)"
plot V(BL) V(BLB) title "Bitlines (Data Input)"
plot V(Q) V(QB) title "Storage Nodes Q and QB"

* Combined plot for complete operation view
plot V(WL) V(BL) V(BLB) V(Q) V(QB) title "Complete SRAM Operation"

* Save the plot
set hcopypscolor = 1
set hcopywidth = 1200
set hcopyheight = 800
hardcopy sram_complete_operation.png png

.endc

.end
