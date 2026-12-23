; ============================================================================
; Function: sub_FFF5A5EE
; Address:  0xFFF5A5EE - 0xFFF5A5F7 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B898 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF5A5EE:
  ; XREF IN: 0xFFF1B898(Code_Near_Call)
  FFF5A5EE  FB5298FB0000      mov.l   #byte_FB98, r5  ; XREF OUT: 0x0000FB98:byte_FB98
  FFF5A5F4  F05F              bclr    #7, [r5].b
  FFF5A5F6  02                rts
