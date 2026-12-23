; ============================================================================
; Function: sub_FFF23CCC
; Address:  0xFFF23CCC - 0xFFF23D43 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23CAE (sub_FFF23CAC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF16B6C (sub_FFF16B6C) [Code_Near_Call]
;   -> 0xFFF16D86 (sub_FFF16D86) [Code_Near_Call]
;   -> 0xFFF15E38 (sub_FFF15E38) [Code_Near_Call]
;   -> 0xFFF145AE (sub_FFF145AE) [Code_Near_Call]
; ============================================================================

sub_FFF23CCC:
  ; XREF IN: 0xFFF23CAE(Code_Near_Call)
  FFF23CCC  7EA6              push.l  r6
  FFF23CCE  6040              sub     #4, sp
  FFF23CD0  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23CD6  B0C5              movu.b  2[r4], r5
  FFF23CD8  6616              mov.l   #1, r6
  FFF23CDA  6105              cmp     #0, r5
  FFF23CDC  2050              beq.b   loc_FFF23D2C  ; XREF OUT: 0xFFF23D2C:loc_FFF23D2C
  FFF23CDE  FB4250060000      mov.l   #byte_650, r4  ; XREF OUT: 0x00000650:byte_650
  FFF23CE4  B04D              movu.b  1[r4], r5
  FFF23CE6  6115              cmp     #1, r5
  FFF23CE8  2136              bne.b   loc_FFF23D1E  ; XREF OUT: 0xFFF23D1E:loc_FFF23D1E
  FFF23CEA  5845              movu.b  [r4], r5
  FFF23CEC  6105              cmp     #0, r5
  FFF23CEE  2014              beq.b   loc_FFF23D02  ; XREF OUT: 0xFFF23D02:loc_FFF23D02
  FFF23CF0  6115              cmp     #1, r5
  FFF23CF2  212C              bne.b   loc_FFF23D1E  ; XREF OUT: 0xFFF23D1E:loc_FFF23D1E
  FFF23CF4  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23CFA  5835              movu.b  [r3], r5
  FFF23CFC  61B5              cmp     #0Bh, r5
  FFF23CFE  2910              blt.b   loc_FFF23D0E  ; XREF OUT: 0xFFF23D0E:loc_FFF23D0E
  FFF23D00  2E1E              bra.b   loc_FFF23D1E  ; XREF OUT: 0xFFF23D1E:loc_FFF23D1E
loc_FFF23D02:
  ; XREF IN: 0xFFF23CEE(Code_Near_Jump)
  FFF23D02  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23D08  5835              movu.b  [r3], r5
  FFF23D0A  61B5              cmp     #0Bh, r5
  FFF23D0C  2B12              ble.b   loc_FFF23D1E  ; XREF OUT: 0xFFF23D1E:loc_FFF23D1E
loc_FFF23D0E:
  ; XREF IN: 0xFFF23CFE(Code_Near_Jump)
  FFF23D0E  EF02              mov.l   sp, r2
  FFF23D10  6601              mov.l   #0, r1
  FFF23D12  055A2EFF          bsr.a   sub_FFF16B6C  ; XREF OUT: 0xFFF16B6C:sub_FFF16B6C
  FFF23D16  6121              cmp     #2, r1
  FFF23D18  2120              bne.b   loc_FFF23D38  ; XREF OUT: 0xFFF23D38:loc_FFF23D38
  FFF23D1A  6626              mov.l   #2, r6
  FFF23D1C  2E1C              bra.b   loc_FFF23D38  ; XREF OUT: 0xFFF23D38:loc_FFF23D38
loc_FFF23D1E:
  ; XREF IN: 0xFFF23CE8(Code_Near_Jump), 0xFFF23CF2(Code_Near_Jump), 0xFFF23D00(Code_Near_Jump), 0xFFF23D0C(Code_Near_Jump)
  FFF23D1E  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23D24  5831              movu.b  [r3], r1
  FFF23D26  056030FF          bsr.a   sub_FFF16D86  ; XREF OUT: 0xFFF16D86:sub_FFF16D86
  FFF23D2A  2E0E              bra.b   loc_FFF23D38  ; XREF OUT: 0xFFF23D38:loc_FFF23D38
loc_FFF23D2C:
  ; XREF IN: 0xFFF23CDC(Code_Near_Jump)
  FFF23D2C  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23D32  5831              movu.b  [r3], r1
  FFF23D34  050421FF          bsr.a   sub_FFF15E38  ; XREF OUT: 0xFFF15E38:sub_FFF15E38
loc_FFF23D38:
  ; XREF IN: 0xFFF23D18(Code_Near_Jump), 0xFFF23D1C(Code_Near_Jump), 0xFFF23D2A(Code_Near_Jump)
  FFF23D38  6611              mov.l   #1, r1
  FFF23D3A  057408FF          bsr.a   sub_FFF145AE  ; XREF OUT: 0xFFF145AE:sub_FFF145AE
  FFF23D3E  EF61              mov.l   r6, r1
  FFF23D40  3F6602            rtsd    #8, r6-r6
