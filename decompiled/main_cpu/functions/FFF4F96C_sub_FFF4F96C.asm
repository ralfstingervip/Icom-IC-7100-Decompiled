; ============================================================================
; Function: sub_FFF4F96C
; Address:  0xFFF4F96C - 0xFFF4F975 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF51399 (sub_FFF5137C) [Code_Near_Call]
;   <- 0xFFF56696 (sub_FFF56685) [Code_Near_Call]
; ============================================================================

sub_FFF4F96C:
  ; XREF IN: 0xFFF51399(Code_Near_Call), 0xFFF56696(Code_Near_Call)
  FFF4F96C  FB523C3E0000      mov.l   #byte_3E3C, r5  ; XREF OUT: 0x00003E3C:byte_3E3C
  FFF4F972  EC51              mov.l   [r5], r1
  FFF4F974  02                rts
