; ============================================================================
; Function: sub_FFF64167
; Address:  0xFFF64167 - 0xFFF641EA (size=131 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63E21 (sub_FFF63D4F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
;   -> 0xFFF652BD (sub_FFF652BD) [Code_Near_Call]
; ============================================================================

sub_FFF64167:
  ; XREF IN: 0xFFF63E21(Code_Near_Call)
  FFF64167  6E67              pushm   r6-r7
  FFF64169  CC25              mov.b   [r2], r5
  FFF6416B  EF27              mov.l   r2, r7
  FFF6416D  EF16              mov.l   r1, r6
  FFF6416F  6105              cmp     #0, r5
  FFF64171  206D              beq.b   loc_FFF641DE  ; XREF OUT: 0xFFF641DE:loc_FFF641DE
  FFF64173  CF33              mov.b   r3, r3
  FFF64175  6103              cmp     #0, r3
  FFF64177  2010              beq.b   loc_FFF64187  ; XREF OUT: 0xFFF64187:loc_FFF64187
  FFF64179  EC61              mov.l   [r6], r1
  FFF6417B  7501FF            cmp     #-1, r1
  FFF6417E  11                beq.s   loc_FFF64187  ; XREF OUT: 0xFFF64187:loc_FFF64187
  FFF6417F  6602              mov.l   #0, r2
  FFF64181  39EFE6            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF64184  F866FF            mov.l   #-1, [r6]
loc_FFF64187:
  ; XREF IN: 0xFFF64177(Code_Near_Jump), 0xFFF6417E(Code_Near_Jump)
  FFF64187  FB4258190000      mov.l   #byte_1958, r4  ; XREF OUT: 0x00001958:byte_1958
  FFF6418D  AB45              mov.l   30h[r4], r5
  FFF6418F  6105              cmp     #0, r5
  FFF64191  2918              blt.b   loc_FFF641A9  ; XREF OUT: 0xFFF641A9:loc_FFF641A9
  FFF64193  F9442C02          mov.b   #2, 2Ch[r4]
  FFF64197  FB3299180100      mov.l   #byte_11899, r3  ; XREF OUT: 0x00011899:byte_11899
  FFF6419D  FB1258190000      mov.l   #byte_1958, r1  ; XREF OUT: 0x00001958:byte_1958
  FFF641A3  6612              mov.l   #1, r2
  FFF641A5  05181100          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
loc_FFF641A9:
  ; XREF IN: 0xFFF64191(Code_Near_Jump)
  FFF641A9  FB4294190000      mov.l   #byte_1994, r4  ; XREF OUT: 0x00001994:byte_1994
  FFF641AF  AB45              mov.l   30h[r4], r5
  FFF641B1  6105              cmp     #0, r5
  FFF641B3  2914              blt.b   loc_FFF641C7  ; XREF OUT: 0xFFF641C7:loc_FFF641C7
  FFF641B5  6603              mov.l   #0, r3
  FFF641B7  F9442C02          mov.b   #2, 2Ch[r4]
  FFF641BB  FB1294190000      mov.l   #byte_1994, r1  ; XREF OUT: 0x00001994:byte_1994
  FFF641C1  EF32              mov.l   r3, r2
  FFF641C3  05FA1000          bsr.a   sub_FFF652BD  ; XREF OUT: 0xFFF652BD:sub_FFF652BD
loc_FFF641C7:
  ; XREF IN: 0xFFF641B3(Code_Near_Jump)
  FFF641C7  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF641CD  EC45              mov.l   [r4], r5
  FFF641CF  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF641D5  F954BA01          mov.b   #1, 0BAh[r5]
  FFF641D9  C074              mov.b   [r7], [r4]
  FFF641DB  3F6702            rtsd    #8, r6-r7
loc_FFF641DE:
  ; XREF IN: 0xFFF64171(Code_Near_Jump)
  FFF641DE  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF641E4  F84400            mov.b   #0, [r4]
  FFF641E7  3F6702            rtsd    #8, r6-r7
