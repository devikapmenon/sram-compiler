* Test 6T SRAM Bitcell
.include "../models/basic_models.lib"
.include "../circuits/6t_bitcell.sp"

* Supply
vdd vdd 0 0.8
* Remove vgnd - just use 0 for ground

* Bitlines with precharge
vpre bl 0 0.8
vpreb blb 0 0.8

* Wordline
vwl wl 0 pulse(0 0.8 1n 10p 10p 2n 5n)

* Instantiate bitcell
xcell bl blb wl vdd 0 q qb sram_6t

* Initial conditions - let's start with storing '1'
.ic v(q)=0.8 v(qb)=0

* Analysis
.tran 10p 10n
.print tran v(wl) v(bl) v(blb) v(q) v(qb)

.control
run
plot v(wl) v(bl) v(blb) v(q) v(qb)
.endc

.end
