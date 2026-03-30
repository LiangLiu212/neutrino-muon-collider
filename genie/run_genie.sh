#!/bin/bash
export DETLOC="PLACEHOLDER"
for i in {1..1}
do
gevgen_fnal \
	-r $i \
	-n 100 \
	-f gsimple:flux/MCC9_FluxHist_volTPCActive.root,hEnumu_cv \
	-g /workspace/simple_det.gdml \
	-L cm -D g_cm3 \
	-o GENIE_CCQE \
	--cross-sections /opt/genie/genie_xsec/genie_xsec/v3_06_00/NULL/AR2320i00000-k250-e1000/data/gxspl-NUsmall.xml \
	--tune AR23_20i_00_000 \
	--event-generator-list CCQE \
	--seed $i
done
