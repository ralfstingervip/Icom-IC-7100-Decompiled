; ============================================================================
; Function: sub_FFF5229A
; Address:  0xFFF5229A - 0xFFF522D2 (size=56 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
; ============================================================================

sub_FFF5229A:
  ; XREF IN: 0xFFF5152F(Data_Offset)
  FFF5229A  7EA6              push.l  r6
  FFF5229C  EF26              mov.l   r2, r6
  FFF5229E  EF12              mov.l   r1, r2
  FFF522A0  FB129A0D0000      mov.l   #byte_D9A, r1  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF522A6  6683              mov.l   #8, r3
  FFF522A8  7F8F              smovf
  FFF522AA  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF522B0  5945EB            movu.b  0EBh[r4], r5
  FFF522B3  6105              cmp     #0, r5
  FFF522B5  2115              bne.b   loc_FFF522CA  ; XREF OUT: 0xFFF522CA:loc_FFF522CA
  FFF522B7  6611              mov.l   #1, r1
  FFF522B9  391AF0            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF522BC  6101              cmp     #0, r1
  FFF522BE  210C              bne.b   loc_FFF522CA  ; XREF OUT: 0xFFF522CA:loc_FFF522CA
  FFF522C0  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF522C6  F944EB01          mov.b   #1, 0EBh[r4]
loc_FFF522CA:
  ; XREF IN: 0xFFF522B5(Code_Near_Jump), 0xFFF522BE(Code_Near_Jump)
  FFF522CA  F86404            mov.b   #4, [r6]
  FFF522CD  6611              mov.l   #1, r1
  FFF522CF  3F6601            rtsd    #4, r6-r6
