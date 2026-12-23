; ============================================================================
; Function: sub_FFF1C280
; Address:  0xFFF1C280 - 0xFFF1C2DF (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B989 (sub_FFF1B771) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF24FE3 (sub_FFF24FE3) [Code_Near_Call]
;   -> 0xFFF18C06 (sub_FFF18C06) [Code_Near_Call]
;   -> 0xFFF244AA (sub_FFF244AA) [Code_Near_Call]
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
; ============================================================================

sub_FFF1C280:
  ; XREF IN: 0xFFF1B989(Code_Near_Call)
  FFF1C280  6E67              pushm   r6-r7
  FFF1C282  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C288  5845              movu.b  [r4], r5
  FFF1C28A  6145              cmp     #4, r5
  FFF1C28C  2150              bne.b   loc_FFF1C2DC  ; XREF OUT: 0xFFF1C2DC:loc_FFF1C2DC
  FFF1C28E  FB72ABD50000      mov.l   #byte_D5AB, r7  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1C294  F074              bset    #4, [r7].b
  FFF1C296  054D8D00          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF1C29A  056CC9FF          bsr.a   sub_FFF18C06  ; XREF OUT: 0xFFF18C06:sub_FFF18C06
loc_FFF1C29E:
  ; XREF IN: 0xFFF1C2DA(Code_Near_Jump)
  FFF1C29E  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1C2A4  B04D              movu.b  1[r4], r5
  FFF1C2A6  755532            cmp     #32h, r5 ; '2'
  FFF1C2A9  230D              bltu.b  loc_FFF1C2B6  ; XREF OUT: 0xFFF1C2B6:loc_FFF1C2B6
  FFF1C2AB  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF1C2B1  3C4100            mov.b   #0, 1[r4]
  FFF1C2B4  F053              bset    #3, [r5].b
loc_FFF1C2B6:
  ; XREF IN: 0xFFF1C2A9(Code_Near_Jump)
  FFF1C2B6  6601              mov.l   #0, r1
  FFF1C2B8  05F28100          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF1C2BC  FB32B9D50000      mov.l   #byte_D5B9, r3  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1C2C2  5835              movu.b  [r3], r5
  FFF1C2C4  6105              cmp     #0, r5
  FFF1C2C6  2116              bne.b   loc_FFF1C2DC  ; XREF OUT: 0xFFF1C2DC:loc_FFF1C2DC
  FFF1C2C8  FB6280B90000      mov.l   #byte_B980, r6  ; XREF OUT: 0x0000B980:byte_B980
loc_FFF1C2CE:
  ; XREF IN: 0xFFF1C2D4(Code_Near_Jump), 0xFFF1C2D8(Code_Near_Jump)
  FFF1C2CE  052D8400          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1C2D2  F464              btst    #4, [r6].b
  FFF1C2D4  21FA              bne.b   loc_FFF1C2CE  ; XREF OUT: 0xFFF1C2CE:loc_FFF1C2CE
  FFF1C2D6  F470              btst    #0, [r7].b
  FFF1C2D8  21F6              bne.b   loc_FFF1C2CE  ; XREF OUT: 0xFFF1C2CE:loc_FFF1C2CE
  FFF1C2DA  2EC4              bra.b   loc_FFF1C29E  ; XREF OUT: 0xFFF1C29E:loc_FFF1C29E
loc_FFF1C2DC:
  ; XREF IN: 0xFFF1C28C(Code_Near_Jump), 0xFFF1C2C6(Code_Near_Jump)
  FFF1C2DC  3F6702            rtsd    #8, r6-r7
