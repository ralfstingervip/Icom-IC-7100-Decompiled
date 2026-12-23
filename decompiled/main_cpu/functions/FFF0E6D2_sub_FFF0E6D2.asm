; ============================================================================
; Function: sub_FFF0E6D2
; Address:  0xFFF0E6D2 - 0xFFF0E6DE (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4464A (sub_FFF44643) [Code_Near_Call]
; ============================================================================

sub_FFF0E6D2:
  ; XREF IN: 0xFFF4464A(Code_Near_Call)
  FFF0E6D2  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF0E6D8  F457              btst    #7, [r5].b
  FFF0E6DA  FCDB11            scne.l  r1
  FFF0E6DD  02                rts
