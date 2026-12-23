; ============================================================================
; Function: sub_FFF57060
; Address:  0xFFF57060 - 0xFFF57069 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B894 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF57060:
  ; XREF IN: 0xFFF1B894(Code_Near_Call)
  FFF57060  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57066  A0D9              mov.l   r1, 0Ch[r5]
  FFF57068  02                rts
