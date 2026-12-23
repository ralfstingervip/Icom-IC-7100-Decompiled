; ============================================================================
; Function: sub_12DCC
; Address:  0x00012DCC - 0x00012E62 (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0x000161EB (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_12DCC:
  ; XREF IN: 0x000161EB(Code_Near_Call)
  00012DCC  EC31BE018000      amar    *(#word_30000), XAR3  ; XREF OUT: 0x00030000:word_30000
  00012DD2  EC61AE            amar    *AR3, XAR2
  00012DD5  B44F01F4          amar    *+AR2(#1F4h)
  00012DD9  4C03              rpt     #3
  00012DDB  E64300            mov     #0, *AR2+
  00012DDE  EC61AE            amar    *AR3, XAR2
  00012DE1  B44F0200          amar    *+AR2(#200h)
  00012DE5  4C44              rpt     #44h
  00012DE7  E64300            mov     #0, *AR2+
  00012DEA  EC61AE            amar    *AR3, XAR2
  00012DED  B44F01F8          amar    *+AR2(#1F8h)
  00012DF1  4C07              rpt     #7
  00012DF3  E64300            mov     #0, *AR2+
  00012DF6  EC61AE            amar    *AR3, XAR2
  00012DF9  B44F0245          amar    *+AR2(#245h)
  00012DFD  4C52              rpt     #52h
  00012DFF  E64300            mov     #0, *AR2+
  00012E02  EC61AE            amar    *AR3, XAR2
  00012E05  B44F0298          amar    *+AR2(#298h)
  00012E09  4C48              rpt     #48h
  00012E0B  E64300            mov     #0, *AR2+
  00012E0E  EC61AE            amar    *AR3, XAR2
  00012E11  B44F0CB0          amar    *+AR2(#0CB0h)
  00012E15  4C02              rpt     #2
  00012E17  E64300            mov     #0, *AR2+
  00012E1A  EC61AE            amar    *AR3, XAR2
  00012E1D  B44F00EC          amar    *+AR2(#0ECh)
  00012E21  4C85              rpt     #85h
  00012E23  E64300            mov     #0, *AR2+
  00012E26  EC61AE            amar    *AR3, XAR2
  00012E29  B44F01E8          amar    *+AR2(#1E8h)
  00012E2D  4C03              rpt     #3
  00012E2F  E64300            mov     #0, *AR2+
  00012E32  EC61AE            amar    *AR3, XAR2
  00012E35  B44F01EC          amar    *+AR2(#1ECh)
  00012E39  4C03              rpt     #3
  00012E3B  E64300            mov     #0, *AR2+
  00012E3E  EC61AE            amar    *AR3, XAR2
  00012E41  B44F01F0          amar    *+AR2(#1F0h)
  00012E45  4C03              rpt     #3
  00012E47  E64300            mov     #0, *AR2+
  00012E4A  EC61AE            amar    *AR3, XAR2
  00012E4D  B44F0B67          amar    *+AR2(#0B67h)
  00012E51  0C0144            rpt     #144h
  00012E54  E64300            mov     #0, *AR2+
  00012E57  B46F02E2          amar    *+AR3(#2E2h)
  00012E5B  4CAB              rpt     #0ABh
  00012E5D  E66300            mov     #0, *AR3+
  00012E60  4804              ret
