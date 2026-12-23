;@ schema_version: "0.0.3"
;@ sequence_version: "0.1.0"
;@ title: 1H 1D with 13C filtering/editing
;@ description: |
;@   1H 1D with 13C filtering/editing via 13C HMQC
;@
;@   - 13C edited by default (i.e. only 1H attached to 13C)
;@   - Set -DFILTERED for 13C filtering (i.e. only 1H attached to 12C)
;@   - With off-resonance presaturation (OFFRES_PRESAT)
;@   - Delays adjusted for zero first-order phase correction
;@ authors:
;@   - Chris Waudby <c.waudby@ucl.ac.uk>
;@ created: 2025-06-23
;@ last_modified: 2026-12-23
;@ repository: github.com/waudbylab/pulseprograms
;@ status: beta
;@ experiment_type: [hmqc, 1d]
;@ features: [filtering, editing, presaturation]
;@ typical_nuclei: [1H, 13C, 15N]
;@ dimensions: [f1]
;@ acquisition_order: [f1]
;@ reference_pulse:
;@ - {channel: f1, duration: p1, power: pl1}
;@ - {channel: f2, duration: p3, power: pl2}



;hmqcphpr
;avance-version (07/04/04)
;HMQC
;2D H-1/X correlation via heteronuclear zero and double quantum
;   coherence
;phase sensitive
;with decoupling during acquisition
;
;A. Bax, R.H. Griffey & B.L. Hawkins, J. Magn. Reson. 55, 301 (1983)
;
;$CLASS=HighRes
;$DIM=2D
;$TYPE=
;$SUBTYPE=
;$COMMENT=


#include <Avance.incl>
#include <Grad.incl>
#include <Delay.incl>

"p2=p1*2"
"d2=1s/(cnst2*2)"
"d11=30m"
"d12=20u"
"d13=4u"

"in0=inf1/2"

"DELTA1=d2-p16-d16"
"DELTA2=d2-p16-d16-d12-4u-de+0.6366*p1"
"acqt0=de"

1 ze 
  d11 pl12:f2
2 d11 do:f2
  4u BLKGRAD

# ifdef OFFRES_PRESAT
    30u fq=cnst21(bf hz):f1
# endif /*OFFRES_PRESAT*/

  d12 pl9:f1
  d1 cw:f1 ph29
  d13 do:f1
  d12 pl1:f1 pl2:f2
  30u fq=0:f1
  50u UNBLKGRAD
  (p3 ph1):f2
  d13
  p16:gp1
  d16*2 

  (p1 ph1):f1

  DELTA1
  p16:gp2
  d16

  ( center (p3 ph3 0.1u p3 ph4):f2 (p2 ph5):f1 )

  d12 pl12:f2
  p16:gp2
  d16
  4u BLKGRAD
  DELTA2

  go=2 ph31 cpd2:f2 
    30m do:f2 mc #0 to 2 F0(zd)
  4u BLKGRAD
exit 
  
  
ph1=0 
ph2=0 
ph3=0 2
ph4=0 0 2 2
ph5=0 0 0 0 1 1 1 1
ph29=0

# ifdef FILTERED
ph31=0 0 0 0 2 2 2 2
# else
ph31=0 2 2 0 2 0 0 2
# endif /*FILTERED*/


;pl1 : f1 channel - power level for pulse (default)
;pl2 : f2 channel - power level for pulse (default)
;pl9 : f1 channel - power level for presaturation
;pl12: f2 channel - power level for CPD/BB decoupling
;p1 : f1 channel -  90 degree high power pulse
;p2 : f1 channel - 180 degree high power pulse
;p3 : f2 channel -  90 degree high power pulse
;p16: homospoil/gradient pulse
;d0 : incremented delay (2D)                         [3 usec]
;d1 : relaxation delay; 1-5 * T1
;d2 : 1/(2J)CH
;d11: delay for disk I/O                             [30 msec]
;d12: delay for power switching                      [20 usec]
;d13: short delay                                    [4 usec]
;d16: delay for homospoil/gradient recovery
;cnst2: = J(CH)
;cnst21: frequency in Hz for off-res presat
;NS: 4 * n
;DS: 16
;cpd2: decoupling according to sequence defined by cpdprg2
;pcpd2: f2 channel - 90 degree pulse for decoupling sequence

;use gradient ratio:    gp 1 : gp 2
;                         31 :   7


;for z-only gradients:
;gpz1: 31%
;gpz2: 7%

;use gradient files:
;gpnam1: SMSQ10.100
;gpnam2: SMSQ10.100

