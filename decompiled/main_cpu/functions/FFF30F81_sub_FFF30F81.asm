; ============================================================================
; Function: sub_FFF30F81
; Address:  0xFFF30F81 - 0xFFF30F8C (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF31163 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF313AC (sub_FFF312EB) [Code_Near_Call]
; ============================================================================

sub_FFF30F81:
  ; XREF IN: 0xFFF31163(Code_Near_Call), 0xFFF313AC(Code_Near_Call)
  FFF30F81  FB227AB10000      mov.l   #byte_B17A, r2  ; XREF OUT: 0x0000B17A:byte_B17A
  FFF30F87  6633              mov.l   #3, r3
  FFF30F89  7F8F              smovf
  FFF30F8B  02                rts
