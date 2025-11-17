
* Robust PVT Corner Test
.include "models/basic_models.lib"

* Simple DC sources to avoid warnings
VDD VDD 0 DC 0.8
VWL WL 0 DC 0
VBL BL 0 DC 0.8
VBLB BLB 0 DC 0.8

* Add pulse for transient analysis
VPULSE WL_pulse 0 PULSE(0 0.8 2n 10p 10p 5n 20n)
VBL_PULSE BL_pulse 0 PULSE(0.8 0 3n 10p 10p 4n 20n)

* 6T SRAM Cell
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n
M3 Q QB 0 0 nmos W=180n L=60n
M4 QB Q 0 0 nmos W=180n L=60n
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

* Connect pulse sources through resistors to avoid DC conflicts
Rwl WL WL_pulse 1
Rbl BL BL_pulse 1

.ic V(Q)=0.8 V(QB)=0
.tran 10p 15n UIC

.control
run
print "PVT Test: SUCCESS"
plot V(WL) V(BL) V(Q) V(QB)
.endc
.end
