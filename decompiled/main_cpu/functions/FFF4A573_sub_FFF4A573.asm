; ============================================================================
; Function: sub_FFF4A573
; Address:  0xFFF4A573 - 0xFFF4A57C (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65F36 (sub_FFF65F18) [Code_Near_Call]
; ============================================================================

sub_FFF4A573:
  ; XREF IN: 0xFFF65F36(Code_Near_Call)
  FFF4A573  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF4A579  B049              movu.b  1[r4], r1
  FFF4A57B  02                rts
