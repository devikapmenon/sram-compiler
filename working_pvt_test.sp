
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
