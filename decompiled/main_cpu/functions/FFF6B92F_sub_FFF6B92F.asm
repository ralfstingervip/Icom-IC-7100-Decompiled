; ============================================================================
; Function: sub_FFF6B92F
; Address:  0xFFF6B92F - 0xFFF6B93A (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FBE4 (sub_FFF4FE07) [Code_Near_Call]
; ============================================================================

sub_FFF6B92F:
  ; XREF IN: 0xFFF4FBE4(Code_Near_Call)
  FFF6B92F  FB22F4210000      mov.l   #byte_21F4, r2  ; XREF OUT: 0x000021F4:byte_21F4
  FFF6B935  6683              mov.l   #8, r3
  FFF6B937  7F8F              smovf
  FFF6B939  02                rts
