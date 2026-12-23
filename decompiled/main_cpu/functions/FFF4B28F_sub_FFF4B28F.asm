; ============================================================================
; Function: sub_FFF4B28F
; Address:  0xFFF4B28F - 0xFFF4B2A8 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A381 (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4B28F:
  ; XREF IN: 0xFFF4A381(Code_Near_Call)
  FFF4B28F  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4B295  5934F7            movu.b  0F7h[r3], r4
  FFF4B298  FB52ACC30000      mov.l   #byte_C3AC, r5  ; XREF OUT: 0x0000C3AC:byte_C3AC
  FFF4B29E  6C14              shll    #1, r4
  FFF4B2A0  FEC454            movu.b  [r4, r5], r4
  FFF4B2A3  C314              mov.b   r4, [r1]
  FFF4B2A5  6611              mov.l   #1, r1
  FFF4B2A7  02                rts
