; ============================================================================
; Function: sub_FFF09FD2
; Address:  0xFFF09FD2 - 0xFFF0A010 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B6B7 (sub_FFF0B6B3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
;   -> 0xFFF09EB9 (sub_FFF09EB9) [Code_Near_Call]
; ============================================================================

sub_FFF09FD2:
  ; XREF IN: 0xFFF0B6B7(Code_Near_Call)
  FFF09FD2  7EA6              push.l  r6
  FFF09FD4  05248603          bsr.a   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF09FD8  6606              mov.l   #0, r6
  FFF09FDA  6101              cmp     #0, r1
  FFF09FDC  2015              beq.b   loc_FFF09FF1  ; XREF OUT: 0xFFF09FF1:loc_FFF09FF1
  FFF09FDE  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF09FE4  F457              btst    #7, [r5].b
  FFF09FE6  2123              bne.b   loc_FFF0A009  ; XREF OUT: 0xFFF0A009:loc_FFF0A009
  FFF09FE8  39D1FE            bsr.w   sub_FFF09EB9  ; XREF OUT: 0xFFF09EB9:sub_FFF09EB9
  FFF09FEB  6101              cmp     #0, r1
  FFF09FED  2119              bne.b   loc_FFF0A006  ; XREF OUT: 0xFFF0A006:loc_FFF0A006
  FFF09FEF  2E1C              bra.b   loc_FFF0A00B  ; XREF OUT: 0xFFF0A00B:loc_FFF0A00B
loc_FFF09FF1:
  ; XREF IN: 0xFFF09FDC(Code_Near_Jump)
  FFF09FF1  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF09FF7  F457              btst    #7, [r5].b
  FFF09FF9  2110              bne.b   loc_FFF0A009  ; XREF OUT: 0xFFF0A009:loc_FFF0A009
  FFF09FFB  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF0A001  5845              movu.b  [r4], r5
  FFF0A003  6105              cmp     #0, r5
  FFF0A005  16                beq.s   loc_FFF0A00B  ; XREF OUT: 0xFFF0A00B:loc_FFF0A00B
loc_FFF0A006:
  ; XREF IN: 0xFFF09FED(Code_Near_Jump)
  FFF0A006  6616              mov.l   #1, r6
  FFF0A008  0B                bra.s   loc_FFF0A00B  ; XREF OUT: 0xFFF0A00B:loc_FFF0A00B
loc_FFF0A009:
  ; XREF IN: 0xFFF09FE6(Code_Near_Jump), 0xFFF09FF9(Code_Near_Jump)
  FFF0A009  6626              mov.l   #2, r6
loc_FFF0A00B:
  ; XREF IN: 0xFFF09FEF(Code_Near_Jump), 0xFFF0A005(Code_Near_Jump), 0xFFF0A008(Code_Near_Jump)
  FFF0A00B  EF61              mov.l   r6, r1
  FFF0A00D  3F6601            rtsd    #4, r6-r6
