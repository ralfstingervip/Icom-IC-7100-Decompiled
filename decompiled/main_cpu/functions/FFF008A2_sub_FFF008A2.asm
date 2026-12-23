; ============================================================================
; Function: sub_FFF008A2
; Address:  0xFFF008A2 - 0xFFF008E1 (size=63 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF01136 (sub_FFF01136) [Code_Near_Call]
;   -> 0xFFF00602 (sub_FFF00602) [Code_Near_Call]
;   -> 0xFFF00865 (sub_FFF00865) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF008A2:
  ; XREF IN: 0xFFF005E0(Data_Offset)
  FFF008A2  7EA6              push.l  r6
  FFF008A4  FB32B0350100      mov.l   #byte_135B0, r3  ; XREF OUT: 0x000135B0:byte_135B0
  FFF008AA  EF16              mov.l   r1, r6
  FFF008AC  5831              movu.b  [r3], r1
  FFF008AE  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF008B4  6011              sub     #1, r1
  FFF008B6  FDC215            shll    #2, r1, r5
  FFF008B9  4B54              add     r5, r4
  FFF008BB  E346              mov.l   r6, [r4]
  FFF008BD  5B11              movu.b  r1, r1
  FFF008BF  05770800          bsr.a   sub_FFF01136  ; XREF OUT: 0xFFF01136:sub_FFF01136
  FFF008C3  6101              cmp     #0, r1
  FFF008C5  12                beq.s   loc_FFF008CF  ; XREF OUT: 0xFFF008CF:loc_FFF008CF
  FFF008C6  F86600            mov.l   #0, [r6]
  FFF008C9  EF61              mov.l   r6, r1
  FFF008CB  0537FDFF          bsr.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
loc_FFF008CF:
  ; XREF IN: 0xFFF008C5(Code_Near_Jump)
  FFF008CF  FB32B0350100      mov.l   #byte_135B0, r3  ; XREF OUT: 0x000135B0:byte_135B0
  FFF008D5  5831              movu.b  [r3], r1
  FFF008D7  6622              mov.l   #2, r2
  FFF008D9  398CFF            bsr.w   sub_FFF00865  ; XREF OUT: 0xFFF00865:sub_FFF00865
  FFF008DC  7EB6              pop     r6
  FFF008DE  38ED00            bra.w   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
