; ============================================================================
; Function: sub_FFF46A5E
; Address:  0xFFF46A5E - 0xFFF46A6C (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4660F (sub_FFF4655C) [Code_Near_Call]
; ============================================================================

sub_FFF46A5E:
  ; XREF IN: 0xFFF4660F(Code_Near_Call)
  FFF46A5E  EF12              mov.l   r1, r2
  FFF46A60  FB12640C0000      mov.l   #byte_C64, r1  ; XREF OUT: 0x00000C64:byte_C64
  FFF46A66  754314            mov.l   #14h, r3
  FFF46A69  7F8F              smovf
  FFF46A6B  02                rts
