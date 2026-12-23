; ============================================================================
; Function: sub_FFF00F78
; Address:  0xFFF00F78 - 0xFFF00FC0 (size=72 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF014EC (sub_FFF014EC) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF00F78:
  ; XREF IN: 0xFFF00654(Data_Offset)
  FFF00F78  7EA6              push.l  r6
  FFF00F7A  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00F80  5853              movu.b  [r5], r3
  FFF00F82  FB427C340100      mov.l   #byte_1347C, r4  ; XREF OUT: 0x0001347C:byte_1347C
  FFF00F88  7135FF            add     #-1, r3, r5
  FFF00F8B  6C25              shll    #2, r5
  FFF00F8D  4B54              add     r5, r4
  FFF00F8F  E341              mov.l   r1, [r4]
  FFF00F91  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00F97  6614              mov.l   #1, r4
  FFF00F99  FE0354            mov.b   r4, [r3, r5]
  FFF00F9C  EC15              mov.l   [r1], r5
  FFF00F9E  6015              sub     #1, r5
  FFF00FA0  5B56              movu.b  r5, r6
  FFF00FA2  EF61              mov.l   r6, r1
  FFF00FA4  05480500          bsr.a   sub_FFF014EC  ; XREF OUT: 0xFFF014EC:sub_FFF014EC
  FFF00FA8  6101              cmp     #0, r1
  FFF00FAA  2010              beq.b   loc_FFF00FBA  ; XREF OUT: 0xFFF00FBA:loc_FFF00FBA
  FFF00FAC  FB42DF350100      mov.l   #byte_135DF, r4  ; XREF OUT: 0x000135DF:byte_135DF
  FFF00FB2  4B64              add     r6, r4
  FFF00FB4  5845              movu.b  [r4], r5
  FFF00FB6  6215              add     #1, r5
  FFF00FB8  C345              mov.b   r5, [r4]
loc_FFF00FBA:
  ; XREF IN: 0xFFF00FAA(Code_Near_Jump)
  FFF00FBA  7EB6              pop     r6
  FFF00FBC  040FFAFF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
