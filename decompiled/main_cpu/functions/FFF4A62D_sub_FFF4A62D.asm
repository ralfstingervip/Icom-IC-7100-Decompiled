; ============================================================================
; Function: sub_FFF4A62D
; Address:  0xFFF4A62D - 0xFFF4A634 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F455 (sub_FFF6F42F) [Code_Near_Call]
; ============================================================================

sub_FFF4A62D:
  ; XREF IN: 0xFFF6F455(Code_Near_Call)
  FFF4A62D  FB12BA0C0000      mov.l   #byte_CBA, r1  ; XREF OUT: 0x00000CBA:byte_CBA
  FFF4A633  02                rts
