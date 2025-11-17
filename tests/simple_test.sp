* Simple SRAM Bitcell Test
.include "../models/basic_models.lib"

* Simple NMOS and PMOS models if basic_models.lib doesn't work
.model nmos nmos (level=1 vto=0.4 kp=120e-6)
.model pmos pmos (level=1 vto=-0.4 kp=40e-6)

* Supply
VDD VDD 0 0.8

* Wordline pulse
VWL WL 0 PULSE(0 0.8 2n 0.1n 0.1n 3n 10n)

* Bitlines - start precharged
VBL BL 0 0.8
VBLB BLB 0 0.8

* Simple 6T SRAM Cell (defined inline)
* PMOS Pull-up
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n

* NMOS Pull-down  
M3 Q QB 0 0 nmos W=180n L=60n
M4 QB Q 0 0 nmos W=180n L=60n

* NMOS Access
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

* Initial condition - store '1'
.ic V(Q)=0.8 V(QB)=0

* Analysis
.tran 0.01n 15n

.control
run
plot V(WL) V(BL) V(BLB) V(Q) V(QB)
* Removed the hardcopy line that was causing error
.endc

.end
