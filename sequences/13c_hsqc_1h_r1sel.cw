;@ schema_version: "0.0.4"
;@ sequence_version: "0.1.0"
;@ title: 13C HSQC for 1H R1sel relaxation
;@ description: |
;@   13C HSQC for measurement of 1H R1sel relaxation
;@
;@   - 1H inversion-recovery
;@   - selective inversion of 13C-bound 1H with BIRD element
;@   - purge element to reset magnetisation before recycle delay
;@ authors:
;@   - Chris Waudby <c.waudby@ucl.ac.uk>
;@ created: 2025-06-23
;@ last_modified: 2026-12-23
;@ repository: github.com/waudbylab/pulseprograms
;@ status: beta
;@ experiment_type: [relaxation, hsqc, 2d]
;@ features: [R1sel, inversion_recovery, echo_antiecho, purge]
;@ typical_nuclei: [1H, 13C, 15N]
;@ dimensions: [relaxation.duration, f2, f1]
;@ acquisition_order: [f1, relaxation.duration, f2]
;@ reference_pulse:
;@ - {channel: f1, duration: p1, power: pl1}
;@ - {channel: f2, duration: p3, power: pl2}
;@ - {channel: f3, duration: p21, power: pl3}
;@ relaxation: {type: R1sel, model: inversion_recovery, channel: f1, duration: T1delay}


#include <Avance.incl>
#include <Grad.incl>
#include <Delay.incl>

define list<delay> T1delay=<$VDLIST>

; loop counter for relaxation delays
"l1=0"

"p2=p1*2"
"d4=1s/(cnst2*4)"
"d11=30m"

#   ifdef LABEL_CN
"p22=p21*2"
#   else
#   endif /*LABEL_CN*/


"d0=3u"

"in0=inf2/2"

"TAU=2*d4-p16-larger(p2,p14)/2-4u"
"DELTA1=d4-p16-larger(p2,p14)/2-de-8u"
"DELTA2=d4-larger(p2,p14)/2"
"DELTA3=d4-larger(p2,p14)/2-p1*2/PI"

#   ifdef LABEL_CN
"DELTA=p16+d16+larger(p2,p22)+d0*2"
#   else
"DELTA=p16+d16+p2+d0*2"
#   endif /*LABEL_CN*/


"acqt0=0"
baseopt_echo

aqseq 312

1 ze
  d11 pl12:f2
2 d11 do:f2

; purge / recycle delay
  20u pl6:f1
  (2mp ph1):f1
  (3mp ph2):f1
  d1

; BIRD inversion of 13C-1H
  10u UNBLKGRAD
  10u pl1:f1
  (p1 ph1)
  4u
  p16:gp3
  d16
  TAU
  (center (p2 ph2) (p14:sp3 ph1):f2 )
  TAU
  p16:gp3
  d16
  4u
  (p1 ph7)

; relaxation time
"d20=T1delay[l1]-4u-p16"
  4u
  p16:gp4
  d20

; begin HSQC
  (p1 ph1)
  DELTA2 pl0:f2
  4u
  (center (p2 ph1) (p14:sp3 ph6):f2 )
  4u
  DELTA2 pl2:f2

#   ifdef TRIMP
  p28 ph1
#   endif /* TRIMP */

  (p1 ph2) (p3 ph3):f2
  d0 

#   ifdef LABEL_CN
  (center (p2 ph5) (p22 ph1):f3 )
#   else
  (p2 ph5)
#   endif /*LABEL_CN*/

  d0
  p16:gp1*EA
  d16 pl0:f2
  4u
  (p24:sp7 ph4):f2
  4u
  DELTA pl2:f2
  (ralign (p1 ph1) (p3 ph4):f2 )
  DELTA3 pl0:f2
  (center (p2 ph1) (p14:sp3 ph1):f2 )
  4u
  p16:gp2
  DELTA1 pl12:f2
  4u BLKGRAD
  go=2 ph31 cpd2:f2
  d11 do:f2 mc #0 to 2 
     F1QF(calclc(l1, 1))
     F2EA(calgrad(EA), caldel(d0, +in0) & calph(ph3, +180) & calph(ph6, +180) & calph(ph31, +180))
exit
   

ph1=0 
ph2=1
ph3=0 2
ph4=0 0 0 0 2 2 2 2
ph5=0 0 2 2
ph6=0
ph7=2
ph31=0 2 0 2 2 0 2 0


;pl0 : 0W
;pl1 : f1 channel - power level for pulse (default)
;pl2 : f2 channel - power level for pulse (default)
;pl3 : f3 channel - power level for pulse (default)
;pl6 : f1 channel - purge (6 kHz)
;pl12: f2 channel - power level for CPD/BB decoupling
;sp3: f2 channel - shaped pulse 180 degree for inversion
;sp7: f2 channel - shaped pulse 180 degree for refocussing
;p1 : f1 channel -  90 degree high power pulse
;p2 : f1 channel - 180 degree high power pulse
;p3 : f2 channel -  90 degree high power pulse
;p14: f2 channel - 180 degree shaped pulse for inversion
;p16: homospoil/gradient pulse
;p22: f3 channel - 180 degree high power pulse
;p24: f2 channel - 180 degree shaped pulse for refocussing
;p28: f1 channel - trim pulse
;d0 : incremented delay (2D)                         [3 usec]
;d1 : relaxation delay; 1-5 * T1
;d4 : 1/(4J)XH
;d11: delay for disk I/O                             [30 msec]
;d16: delay for homospoil/gradient recovery
;cnst2: = J(XH)
;inf1: 1/SW(X) = 2 * DW(X)
;in0: 1/(2 * SW(X)) = DW(X)
;nd0: 2
;ns: 1 * n
;ds: >= 16
;td1: number of experiments
;FnMODE: echo-antiecho
;cpd2: decoupling according to sequence defined by cpdprg2
;pcpd2: f2 channel - 90 degree pulse for decoupling sequence


;for z-only gradients:
;gpz1: 80%
;gpz2: 20.1% for C-13, 8.1% for N-15
;gpz3: 7%
;gpz4: 53%

;use gradient files:   
;gpnam1: SMSQ10.100
;gpnam2: SMSQ10.100
;gpnam3: SMSQ10.100
;gpnam4: SMSQ10.100

                                          ;preprocessor-flags-start
;LABEL_CN: for C-13 and N-15 labeled samples start experiment with 
;             option -DLABEL_CN (eda: ZGOPTNS)
;TRIMP: to use trimpulse p28@pl1 start experiment with
;          option -DTRIMP (eda: ZGOPTNS)
                                          ;preprocessor-flags-end

