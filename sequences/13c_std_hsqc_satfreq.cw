;@ schema_version: "0.0.4"
;@ sequence_version: "0.1.0"
;@ title: 13C STD-HSQC (varying saturation frequency)
;@ description: |
;@   13C STD-HSQC (varying saturation frequency)
;@ authors:
;@   - Chris Waudby <c.waudby@ucl.ac.uk>
;@ created: 2025-06-23
;@ last_modified: 2026-12-23
;@ repository: github.com/waudbylab/pulseprograms
;@ status: beta
;@ experiment_type: [std, hsqc, 2d]
;@ features: [echo_antiecho]
;@ typical_nuclei: [1H, 13C, 15N]
;@ dimensions: [std.offset, f2, f1]
;@ acquisition_order: [f1, std.offset, f2]
;@ reference_pulse:
;@ - {channel: f1, duration: p1, power: pl1}
;@ - {channel: f2, duration: p3, power: pl2}
;@ - {channel: f3, duration: p21, power: pl3}
;@ std: {channel: f1, power: sp13, duration: d20, offset: stdlist}
