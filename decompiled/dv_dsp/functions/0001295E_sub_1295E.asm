; ============================================================================
; Function: sub_1295E
; Address:  0x0001295E - 0x00012993 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0x000161E7 (sub_1619A) [Code_Near_Call]
; ============================================================================

sub_1295E:
  ; XREF IN: 0x000161E7(Code_Near_Call)
  0001295E  EC31BE018000      amar    *(#word_30000), XAR3  ; XREF OUT: 0x00030000:word_30000
  00012964  EC61AE            amar    *AR3, XAR2
  00012967  B44F0172          amar    *+AR2(#172h)
  0001296B  4C5C              rpt     #5Ch
  0001296D  E64300            mov     #0, *AR2+
  00012970  EC61AE            amar    *AR3, XAR2
  00012973  B44F0CAD          amar    *+AR2(#0CADh)
  00012977  4C02              rpt     #2
  00012979  E64300            mov     #0, *AR2+
  0001297C  EC61AE            amar    *AR3, XAR2
  0001297F  B44F01D8          amar    *+AR2(#1D8h)
  00012983  4C0B              rpt     #0Bh
  00012985  E64300            mov     #0, *AR2+
  00012988  B46F01E4          amar    *+AR3(#1E4h)
  0001298C  4C03              rpt     #3
  0001298E  E66300            mov     #0, *AR3+
  00012991  4804              ret
