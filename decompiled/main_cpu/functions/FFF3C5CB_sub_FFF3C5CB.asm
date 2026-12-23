; ============================================================================
; Function: sub_FFF3C5CB
; Address:  0xFFF3C5CB - 0xFFF3C603 (size=56 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6AC8C (sub_FFF6AC8C) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF3C5CB:
  ; XREF IN: 0xFFF8647C(Data_Offset)
  FFF3C5CB  7EA6              push.l  r6
  FFF3C5CD  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3C5D3  5A453001          movu.b  130h[r4], r5
  FFF3C5D7  6115              cmp     #1, r5
  FFF3C5D9  2015              beq.b   loc_FFF3C5EE  ; XREF OUT: 0xFFF3C5EE:loc_FFF3C5EE
  FFF3C5DB  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF3C5E1  5845              movu.b  [r4], r5
  FFF3C5E3  6115              cmp     #1, r5
  FFF3C5E5  11                beq.s   loc_FFF3C5EE  ; XREF OUT: 0xFFF3C5EE:loc_FFF3C5EE
  FFF3C5E6  05A6E602          bsr.a   sub_FFF6AC8C  ; XREF OUT: 0xFFF6AC8C:sub_FFF6AC8C
  FFF3C5EA  EF16              mov.l   r1, r6
  FFF3C5EC  2E12              bra.b   loc_FFF3C5FE  ; XREF OUT: 0xFFF3C5FE:loc_FFF3C5FE
loc_FFF3C5EE:
  ; XREF IN: 0xFFF3C5D9(Code_Near_Jump), 0xFFF3C5E5(Code_Near_Jump)
  FFF3C5EE  6616              mov.l   #1, r6
  FFF3C5F0  F81402            mov.b   #2, [r1]
  FFF3C5F3  6603              mov.l   #0, r3
  FFF3C5F5  EF62              mov.l   r6, r2
  FFF3C5F7  754147            mov.l   #47h, r1 ; 'G'
  FFF3C5FA  05B449FD          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF3C5FE:
  ; XREF IN: 0xFFF3C5EC(Code_Near_Jump)
  FFF3C5FE  EF61              mov.l   r6, r1
  FFF3C600  3F6601            rtsd    #4, r6-r6
