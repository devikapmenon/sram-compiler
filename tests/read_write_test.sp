* SRAM Read/Write Test
.include "../models/basic_models.lib"

* Supply
VDD VDD 0 0.8

* Wordline - activates for read/write
VWL WL 0 PULSE(0 0.8 5n 0.01n 0.01n 4n 20n)

* Bitlines - simulate write operation
* First precharge both high, then drive one low for write
VBL BL 0 PWL(0 0.8 4n 0.8 5n 0.8 6n 0 15n 0 16n 0.8)
VBLB BLB 0 PWL(0 0.8 15n 0.8)

* 6T SRAM Cell
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n
M3 Q QB 0 0 nmos W=180n L=60n  
M4 QB Q 0 0 nmos W=180n L=60n
M5 BL WL Q 0 nmos W=120n L=60n
M6 BLB WL QB 0 nmos W=120n L=60n

* Start with storing 0 (Q=0, QB=1)
.ic V(Q)=0 V(QB)=0.8

* Analysis
.tran 0.01n 25n UIC

.control
run
* Plot all important signals
plot V(WL) title "Wordline"
plot V(BL) V(BLB) title "Bitlines" 
plot V(Q) V(QB) title "Storage Nodes Q and QB"
* Combined plot
plot V(WL) V(BL) V(BLB) V(Q) V(QB) title "SRAM Operation"

* Print some values at key times
print V(Q) V(QB) at 4n  # Before WL activation
print V(Q) V(QB) at 10n # During write
print V(Q) V(QB) at 20n # After operation
.endc

.end
