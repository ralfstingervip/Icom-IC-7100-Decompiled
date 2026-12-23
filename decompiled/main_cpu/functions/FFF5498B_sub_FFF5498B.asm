; ============================================================================
; Function: sub_FFF5498B
; Address:  0xFFF5498B - 0xFFF54998 (size=13 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF117C3 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF30EAC (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F5D (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF3B686 (sub_FFF3B63F) [Code_Near_Jump]
;   <- 0xFFF51E72 (sub_FFF51DE2) [Code_Near_Jump]
;   <- 0xFFF54CA8 (sub_FFF54BD1) [Code_Near_Call]
; ============================================================================

sub_FFF5498B:
  ; XREF IN: 0xFFF117C3(Code_Near_Call), 0xFFF30EAC(Code_Near_Call), 0xFFF30F5D(Code_Near_Call), 0xFFF3B686(Code_Near_Jump), 0xFFF51E72(Code_Near_Jump), 0xFFF54CA8(Code_Near_Call)
  FFF5498B  FB42AC0F0000      mov.l   #byte_FAC, r4  ; XREF OUT: 0x00000FAC:byte_FAC
  FFF54991  F846FF            mov.l   #-1, [r4]
  FFF54994  3C44FF            mov.b   #-1, 4[r4]
  FFF54997  02                rts
