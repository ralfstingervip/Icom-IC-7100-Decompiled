; ============================================================================
; Function: sub_FFF51DE2
; Address:  0xFFF51DE2 - 0xFFF51E7A (size=152 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51319 (sub_FFF3B9AE) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4D816 (sub_FFF4D816) [Code_Near_Call]
;   -> 0xFFF4D7B3 (sub_FFF4D7B3) [Code_Near_Call]
;   -> 0xFFF4C909 (sub_FFF4C909) [Code_Near_Call]
;   -> 0xFFF53209 (sub_FFF53209) [Code_Near_Call]
;   -> 0xFFF521EF (sub_FFF521EF) [Code_Near_Call]
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
;   -> 0xFFF548F6 (sub_FFF548F6) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF54920 (sub_FFF54920) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Jump]
;   -> 0xFFF54920 (sub_FFF54920) [Code_Near_Jump]
; ============================================================================

sub_FFF51DE2:
  ; XREF IN: 0xFFF51319(Code_Near_Call)
  FFF51DE2  FB42B00D0000      mov.l   #byte_DB0, r4  ; XREF OUT: 0x00000DB0:byte_DB0
  FFF51DE8  5845              movu.b  [r4], r5
  FFF51DEA  6145              cmp     #4, r5
  FFF51DEC  2010              beq.b   loc_FFF51DFC  ; XREF OUT: 0xFFF51DFC:loc_FFF51DFC
  FFF51DEE  6155              cmp     #5, r5
  FFF51DF0  2018              beq.b   loc_FFF51E08  ; XREF OUT: 0xFFF51E08:loc_FFF51E08
  FFF51DF2  6165              cmp     #6, r5
  FFF51DF4  2020              beq.b   loc_FFF51E14  ; XREF OUT: 0xFFF51E14:loc_FFF51E14
  FFF51DF6  61A5              cmp     #0Ah, r5
  FFF51DF8  2028              beq.b   loc_FFF51E20  ; XREF OUT: 0xFFF51E20:loc_FFF51E20
  FFF51DFA  2E31              bra.b   loc_FFF51E2B  ; XREF OUT: 0xFFF51E2B:loc_FFF51E2B
loc_FFF51DFC:
  ; XREF IN: 0xFFF51DEC(Code_Near_Jump)
  FFF51DFC  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51E02  0514BAFF          bsr.a   sub_FFF4D816  ; XREF OUT: 0xFFF4D816:sub_FFF4D816
  FFF51E06  2E28              bra.b   loc_FFF51E2E  ; XREF OUT: 0xFFF51E2E:loc_FFF51E2E
loc_FFF51E08:
  ; XREF IN: 0xFFF51DF0(Code_Near_Jump)
  FFF51E08  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51E0E  05A5B9FF          bsr.a   sub_FFF4D7B3  ; XREF OUT: 0xFFF4D7B3:sub_FFF4D7B3
  FFF51E12  2E1C              bra.b   loc_FFF51E2E  ; XREF OUT: 0xFFF51E2E:loc_FFF51E2E
loc_FFF51E14:
  ; XREF IN: 0xFFF51DF4(Code_Near_Jump)
  FFF51E14  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51E1A  05EFAAFF          bsr.a   sub_FFF4C909  ; XREF OUT: 0xFFF4C909:sub_FFF4C909
  FFF51E1E  2E10              bra.b   loc_FFF51E2E  ; XREF OUT: 0xFFF51E2E:loc_FFF51E2E
loc_FFF51E20:
  ; XREF IN: 0xFFF51DF8(Code_Near_Jump)
  FFF51E20  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51E26  05E31300          bsr.a   sub_FFF53209  ; XREF OUT: 0xFFF53209:sub_FFF53209
  FFF51E2A  0C                bra.s   loc_FFF51E2E  ; XREF OUT: 0xFFF51E2E:loc_FFF51E2E
loc_FFF51E2B:
  ; XREF IN: 0xFFF51DFA(Code_Near_Jump)
  FFF51E2B  39C403            bsr.w   sub_FFF521EF  ; XREF OUT: 0xFFF521EF:sub_FFF521EF
loc_FFF51E2E:
  ; XREF IN: 0xFFF51E06(Code_Near_Jump), 0xFFF51E12(Code_Near_Jump), 0xFFF51E1E(Code_Near_Jump), 0xFFF51E2A(Code_Near_Jump)
  FFF51E2E  FB42B00D0000      mov.l   #byte_DB0, r4  ; XREF OUT: 0x00000DB0:byte_DB0
  FFF51E34  5845              movu.b  [r4], r5
  FFF51E36  6165              cmp     #6, r5
  FFF51E38  203E              beq.b   loc_FFF51E76  ; XREF OUT: 0xFFF51E76:loc_FFF51E76
  FFF51E3A  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51E40  5945B4            movu.b  0B4h[r4], r5
  FFF51E43  FD74C50C          tst     #0Ch, r5
  FFF51E47  2027              beq.b   loc_FFF51E6E  ; XREF OUT: 0xFFF51E6E:loc_FFF51E6E
  FFF51E49  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF51E4F  05295C00          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF51E53  6101              cmp     #0, r1
  FFF51E55  2119              bne.b   loc_FFF51E6E  ; XREF OUT: 0xFFF51E6E:loc_FFF51E6E
  FFF51E57  FB22A60D0000      mov.l   #byte_DA6, r2  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF51E5D  FB12A20D0000      mov.l   #byte_DA2, r1  ; XREF OUT: 0x00000DA2:byte_DA2
  FFF51E63  05932A00          bsr.a   sub_FFF548F6  ; XREF OUT: 0xFFF548F6:sub_FFF548F6
  FFF51E67  6611              mov.l   #1, r1
  FFF51E69  05562E00          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF51E6D  0D                bra.s   loc_FFF51E72  ; XREF OUT: 0xFFF51E72:loc_FFF51E72
loc_FFF51E6E:
  ; XREF IN: 0xFFF51E47(Code_Near_Jump), 0xFFF51E55(Code_Near_Jump)
  FFF51E6E  05B22A00          bsr.a   sub_FFF54920  ; XREF OUT: 0xFFF54920:sub_FFF54920
loc_FFF51E72:
  ; XREF IN: 0xFFF51E6D(Code_Near_Jump)
  FFF51E72  04192B00          bra.a   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
loc_FFF51E76:
  ; XREF IN: 0xFFF51E38(Code_Near_Jump)
  FFF51E76  04AA2A00          bra.a   sub_FFF54920  ; XREF OUT: 0xFFF54920:sub_FFF54920
