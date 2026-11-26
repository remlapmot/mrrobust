* master do-file for running cscripts
* 2020-01-17

local path = subinstr("`c(pwd)'", "cscripts", "", 1)
cap noi adopath ++ "`path'"

cap noi log close _all
log using master.log, text replace name(master)

cscript master

* SSC requires code to run with variable abbreviation turned off
local varabbrev = c(varabbrev)
set varabbrev off

cap noi ado describe mrrobust

local cscripts ///
mr ///
mrdeps ///
mregger ///
mreggerplot ///
mreggersimex ///
mrforest ///
mrfunnel ///
mrivests ///
mrmedian ///
mrmedianobs ///
mrmodal ///
mrmodalplot ///
mrratio ///
mrmvivw ///
mrmvegger ///
helpfiles ///
mrleaveoneout

foreach dofile of local cscripts {
    log using `dofile'.log, text replace name(`dofile')
    do `dofile'
    log close `dofile'
}

log close _all

set varabbrev `varabbrev'

cap noi adopath - "`path'"
