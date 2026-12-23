; ============================================================================
; Function: sub_14AD4
; Address:  0x00014AD4 - 0x00014AE7 (size=19 bytes, chunks=1)
; Callers (3):
;   <- 0x000135AC (sub_133B3) [Code_Near_Call]
;   <- 0x00016300 (sub_1623F) [Code_Near_Call]
;   <- 0x0001632C (sub_1623F) [Code_Near_Call]
; ============================================================================

sub_14AD4:
  ; XREF IN: 0x000135AC(Code_Near_Call), 0x00016300(Code_Near_Call), 0x0001632C(Code_Near_Call)
  00014AD4  E63100001919      mov     #0, *(#word_3232)  ; XREF OUT: 0x00003232:word_3232
  00014ADA  EC31BE001908      amar    *(#word_3210), XAR3  ; XREF OUT: 0x00003210:word_3210
  00014AE0  4C05              rpt     #5
  00014AE2  E66300            mov     #0, *AR3+
  00014AE5  4804              ret
