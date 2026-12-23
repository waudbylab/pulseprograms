;@ schema_version: "0.0.4"
;@ sequence_version: "0.1.0"
;@ title: 13C HSQC for 1H R1 relaxation
;@ description: |
;@   13C HSQC for measurement of 1H R1 relaxation
;@
;@   - hard 1H inversion-recovery
;@   - purge element to reset magnetisation before recycle delay
;@ authors:
;@   - Chris Waudby <c.waudby@ucl.ac.uk>
;@ created: 2025-06-23
;@ last_modified: 2026-12-23
;@ repository: github.com/waudbylab/pulseprograms
;@ status: beta
;@ experiment_type: [relaxation, hsqc, 2d]
;@ features: [R1, inversion_recovery, echo_antiecho, purge]
;@ typical_nuclei: [1H, 13C, 15N]
;@ dimensions: [relaxation.duration, f2, f1]
;@ acquisition_order: [f1, relaxation.duration, f2]
;@ reference_pulse:
;@ - {channel: f1, duration: p1, power: pl1}
;@ - {channel: f2, duration: p3, power: pl2}
;@ - {channel: f3, duration: p21, power: pl3}
;@ relaxation: {type: R1, model: inversion_recovery, channel: f1, duration: T1delay}
