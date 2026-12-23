; ============================================================================
; Function: sub_FFF2BEA3
; Address:  0xFFF2BEA3 - 0xFFF2BEC1 (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2BD47 (sub_FFF2BC7E) [Code_Near_Call]
;   <- 0xFFF2C8E5 (sub_FFF2C8DA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C8C0 (sub_FFF2C8C0) [Code_Near_Call]
; ============================================================================

sub_FFF2BEA3:
  ; XREF IN: 0xFFF2BD47(Code_Near_Call), 0xFFF2C8E5(Code_Near_Call)
  FFF2BEA3  7EA6              push.l  r6
  FFF2BEA5  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2BEAB  594595            movu.b  95h[r4], r5
  FFF2BEAE  6606              mov.l   #0, r6
  FFF2BEB0  6115              cmp     #1, r5
  FFF2BEB2  1A                bne.s   loc_FFF2BEBC  ; XREF OUT: 0xFFF2BEBC:loc_FFF2BEBC
  FFF2BEB3  390D0A            bsr.w   sub_FFF2C8C0  ; XREF OUT: 0xFFF2C8C0:sub_FFF2C8C0
  FFF2BEB6  6141              cmp     #4, r1
  FFF2BEB8  2904              blt.b   loc_FFF2BEBC  ; XREF OUT: 0xFFF2BEBC:loc_FFF2BEBC
  FFF2BEBA  6616              mov.l   #1, r6
loc_FFF2BEBC:
  ; XREF IN: 0xFFF2BEB2(Code_Near_Jump), 0xFFF2BEB8(Code_Near_Jump)
  FFF2BEBC  EF61              mov.l   r6, r1
  FFF2BEBE  3F6601            rtsd    #4, r6-r6
