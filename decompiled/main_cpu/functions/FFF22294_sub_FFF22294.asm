; ============================================================================
; Function: sub_FFF22294
; Address:  0xFFF22294 - 0xFFF222AA (size=22 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF222FA (sub_FFF222FA) [Code_Near_Call]
; ============================================================================

sub_FFF22294:
  ; XREF IN: 0xFFF2224E(Data_Offset)
  FFF22294  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF2229A  5851              movu.b  [r5], r1
  FFF2229C  395E00            bsr.w   sub_FFF222FA  ; XREF OUT: 0xFFF222FA:sub_FFF222FA
  FFF2229F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF222A5  F054              bset    #4, [r5].b
  FFF222A7  6641              mov.l   #4, r1
  FFF222A9  02                rts
