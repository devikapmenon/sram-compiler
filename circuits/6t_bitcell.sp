* 6T SRAM Bitcell - Simplified version
.SUBCKT sram_6t BL BLB WL VDD GND
* Internal nodes Q and QB are implicit

* Pull-up PMOS (weak)
M1 Q QB VDD VDD pmos W=120n L=60n
M2 QB Q VDD VDD pmos W=120n L=60n

* Pull-down NMOS (strong)  
M3 Q QB GND GND nmos W=180n L=60n
M4 QB Q GND GND nmos W=180n L=60n

* Access NMOS
M5 BL WL Q GND nmos W=120n L=60n
M6 BLB WL QB GND nmos W=120n L=60n

.ENDS sram_6t
