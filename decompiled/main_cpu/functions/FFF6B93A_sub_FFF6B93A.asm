; ============================================================================
; Function: sub_FFF6B93A
; Address:  0xFFF6B93A - 0xFFF6B945 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FBEC (sub_FFF4FE07) [Code_Near_Call]
; ============================================================================

sub_FFF6B93A:
  ; XREF IN: 0xFFF4FBEC(Code_Near_Call)
  FFF6B93A  FB22FD210000      mov.l   #byte_21FD, r2  ; XREF OUT: 0x000021FD:byte_21FD
  FFF6B940  6683              mov.l   #8, r3
  FFF6B942  7F8F              smovf
  FFF6B944  02                rts
