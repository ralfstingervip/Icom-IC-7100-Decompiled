; ============================================================================
; Function: sub_FFF4F9AE
; Address:  0xFFF4F9AE - 0xFFF4F9B7 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF120AC (sub_FFF1208F) [Code_Near_Call]
; ============================================================================

sub_FFF4F9AE:
  ; XREF IN: 0xFFF120AC(Code_Near_Call)
  FFF4F9AE  FB52383F0000      mov.l   #byte_3F38, r5  ; XREF OUT: 0x00003F38:byte_3F38
  FFF4F9B4  EC51              mov.l   [r5], r1
  FFF4F9B6  02                rts
