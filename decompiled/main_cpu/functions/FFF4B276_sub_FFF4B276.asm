; ============================================================================
; Function: sub_FFF4B276
; Address:  0xFFF4B276 - 0xFFF4B28F (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A36A (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4B276:
  ; XREF IN: 0xFFF4A36A(Code_Near_Call)
  FFF4B276  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4B27C  5954F7            movu.b  0F7h[r5], r4
  FFF4B27F  FB32ABC30000      mov.l   #byte_C3AB, r3  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF4B285  6C14              shll    #1, r4
  FFF4B287  FEC434            movu.b  [r4, r3], r4
  FFF4B28A  C314              mov.b   r4, [r1]
  FFF4B28C  6611              mov.l   #1, r1
  FFF4B28E  02                rts
