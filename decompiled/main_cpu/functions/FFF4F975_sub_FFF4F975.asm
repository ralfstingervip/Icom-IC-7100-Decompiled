; ============================================================================
; Function: sub_FFF4F975
; Address:  0xFFF4F975 - 0xFFF4F97E (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53DD6 (sub_FFF53DB9) [Code_Near_Call]
; ============================================================================

sub_FFF4F975:
  ; XREF IN: 0xFFF53DD6(Code_Near_Call)
  FFF4F975  FB52403E0000      mov.l   #byte_3E40, r5  ; XREF OUT: 0x00003E40:byte_3E40
  FFF4F97B  EC51              mov.l   [r5], r1
  FFF4F97D  02                rts
