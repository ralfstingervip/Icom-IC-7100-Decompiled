; ============================================================================
; Function: sub_FFF0A6E9
; Address:  0xFFF0A6E9 - 0xFFF0A708 (size=31 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0A6E9:
  ; XREF IN: 0xFFF7D76C(Data_Offset)
  FFF0A6E9  7EA6              push.l  r6
  FFF0A6EB  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0A6F1  5A45B105          movu.b  5B1h[r4], r5
  FFF0A6F5  6616              mov.l   #1, r6
  FFF0A6F7  6105              cmp     #0, r5
  FFF0A6F9  1A                bne.s   loc_FFF0A703  ; XREF OUT: 0xFFF0A703:loc_FFF0A703
  FFF0A6FA  05B08E03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A6FE  6101              cmp     #0, r1
  FFF0A700  1B                bne.s   loc_FFF0A703  ; XREF OUT: 0xFFF0A703:loc_FFF0A703
  FFF0A701  6606              mov.l   #0, r6
loc_FFF0A703:
  ; XREF IN: 0xFFF0A6F9(Code_Near_Jump), 0xFFF0A700(Code_Near_Jump)
  FFF0A703  EF61              mov.l   r6, r1
  FFF0A705  3F6601            rtsd    #4, r6-r6
