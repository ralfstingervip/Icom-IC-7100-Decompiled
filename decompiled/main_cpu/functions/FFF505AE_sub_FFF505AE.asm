; ============================================================================
; Function: sub_FFF505AE
; Address:  0xFFF505AE - 0xFFF505CB (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41341 (sub_FFF41339) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
; ============================================================================

sub_FFF505AE:
  ; XREF IN: 0xFFF41341(Code_Near_Call)
  FFF505AE  7EA6              push.l  r6
  FFF505B0  FB42DEE90000      mov.l   #byte_E9DE, r4  ; XREF OUT: 0x0000E9DE:byte_E9DE
  FFF505B6  5845              movu.b  [r4], r5
  FFF505B8  6606              mov.l   #0, r6
  FFF505BA  6115              cmp     #1, r5
  FFF505BC  1A                bne.s   loc_FFF505C6  ; XREF OUT: 0xFFF505C6:loc_FFF505C6
  FFF505BD  05FCD6FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF505C1  6101              cmp     #0, r1
  FFF505C3  13                beq.s   loc_FFF505C6  ; XREF OUT: 0xFFF505C6:loc_FFF505C6
  FFF505C4  6616              mov.l   #1, r6
loc_FFF505C6:
  ; XREF IN: 0xFFF505BC(Code_Near_Jump), 0xFFF505C3(Code_Near_Jump)
  FFF505C6  EF61              mov.l   r6, r1
  FFF505C8  3F6601            rtsd    #4, r6-r6
