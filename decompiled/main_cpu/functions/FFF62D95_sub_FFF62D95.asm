; ============================================================================
; Function: sub_FFF62D95
; Address:  0xFFF62D95 - 0xFFF62DA8 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B2F (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF62D95:
  ; XREF IN: 0xFFF64B2F(Code_Near_Call)
  FFF62D95  FB420B1A0100      mov.l   #byte_11A0B, r4  ; XREF OUT: 0x00011A0B:byte_11A0B
  FFF62D9B  FB320C1A0100      mov.l   #byte_11A0C, r3  ; XREF OUT: 0x00011A0C:byte_11A0C
  FFF62DA1  5841              movu.b  [r4], r1
  FFF62DA3  5834              movu.b  [r3], r4
  FFF62DA5  5741              or      r4, r1
  FFF62DA7  02                rts
