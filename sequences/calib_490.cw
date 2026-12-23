;@ schema_version: "0.0.3"
;@ sequence_version: "1.0.0"
;@ title: Pulse calibration (4 x 90)
;@ description: |
;@   Pulse calibration (4 x 90)
;@
;@   - p1 multiplied by 4, look for water null
;@ authors:
;@   - Chris Waudby <c.waudby@ucl.ac.uk>
;@ created: 2026-12-23
;@ last_modified: 2026-12-23
;@ repository: github.com/waudbylab/pulseprograms
;@ status: beta
;@ experiment_type: [calibration, 1d]
;@ features: [4x90]
;@ typical_nuclei: [[1H,19F]]
;@ dimensions: [f1]
;@ acquisition_order: [f1]
;@ reference_pulse:
;@ - {channel: f1, duration: p1, power: pl1}
;@ calibration:
;@   type: nutation
;@   channel: f1
;@   power: pl1
;@   duration: p4
;@   model: sine_modulated

#include <Avance.incl>

"acqt0=-4*(2/3.1416)*p1"
"p4=p1*4"

1 ze
2 30m
  d1
  p4 ph1
  go=2 ph31
  30m mc #0 to 2 F0(zd)
exit


ph1=0 2 2 0 1 3 3 1
ph31=0 2 2 0 1 3 3 1

;pl1 : f1 channel - power level for pulse (default)
;p1 : f1 channel -  high power pulse
;d1 : relaxation delay; 1-5 * T1
;NS: 1 * n, total number of scans: NS * TD0
