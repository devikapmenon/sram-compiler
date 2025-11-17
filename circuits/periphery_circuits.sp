
* Sense Amplifier
.SUBCKT sense_amp bl blb out en vdd gnd
M1 out blb n1 gnd nmos W=240n L=60n
M2 n1 bl out gnd nmos W=240n L=60n  
M3 out en vdd vdd pmos W=360n L=60n
.ENDS sense_amp

* Wordline Driver
.SUBCKT wl_driver in out vdd gnd
M1 out in vdd vdd pmos W=480n L=60n
M2 out in gnd gnd nmos W=240n L=60n
.ENDS wl_driver

* Precharge Circuit
.SUBCKT precharge_circuit bl blb pre vdd
M1 bl pre vdd vdd pmos W=240n L=60n
M2 blb pre vdd vdd pmos W=240n L=60n
M3 bl blb vdd vdd pmos W=120n L=60n
.ENDS precharge_circuit
