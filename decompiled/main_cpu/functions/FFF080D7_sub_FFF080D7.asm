; ============================================================================
; Function: sub_FFF080D7
; Address:  0xFFF080D7 - 0xFFF08159 (size=130 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF39FB2 (sub_FFF39FB2) [Code_Near_Call]
; ============================================================================

sub_FFF080D7:
  ; XREF IN: 0xFFF7D644(Data_Offset)
  FFF080D7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF080DD  6611              mov.l   #1, r1
  FFF080DF  F5564A            btst    #6, 4Ah[r5].b
  FFF080E2  13                beq.s   loc_FFF080E5  ; XREF OUT: 0xFFF080E5:loc_FFF080E5
  FFF080E3  6621              mov.l   #2, r1
loc_FFF080E5:
  ; XREF IN: 0xFFF080E2(Code_Near_Jump)
  FFF080E5  2E19              bra.b   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080E7:
  ; XREF IN: 0xFFF7D654(Data_Offset)
  FFF080E7  6611              mov.l   #1, r1
  FFF080E9  2E15              bra.b   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080EB:
  ; XREF IN: 0xFFF7D664(Data_Offset)
  FFF080EB  6601              mov.l   #0, r1
  FFF080ED  2E11              bra.b   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080EF:
  ; XREF IN: 0xFFF7D674(Data_Offset)
  FFF080EF  6651              mov.l   #5, r1
  FFF080F1  2E0D              bra.b   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080F3:
  ; XREF IN: 0xFFF7D684(Data_Offset)
  FFF080F3  6641              mov.l   #4, r1
  FFF080F5  09                bra.s   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080F6:
  ; XREF IN: 0xFFF7D694(Data_Offset)
  FFF080F6  6621              mov.l   #2, r1
  FFF080F8  0E                bra.s   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080F9:
  ; XREF IN: 0xFFF7D6A4(Data_Offset)
  FFF080F9  6661              mov.l   #6, r1
  FFF080FB  0B                bra.s   loc_FFF080FE  ; XREF OUT: 0xFFF080FE:loc_FFF080FE
loc_FFF080FC:
  ; XREF IN: 0xFFF7D6B4(Data_Offset)
  FFF080FC  66A1              mov.l   #0Ah, r1
loc_FFF080FE:
  ; XREF IN: 0xFFF080E5(Code_Near_Jump), 0xFFF080E9(Code_Near_Jump), 0xFFF080ED(Code_Near_Jump), 0xFFF080F1(Code_Near_Jump), 0xFFF080F5(Code_Near_Jump), 0xFFF080F8(Code_Near_Jump), 0xFFF080FB(Code_Near_Jump)
  FFF080FE  6E68              pushm   r6-r8
  FFF08100  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF08106  F54732            btst    #7, 32h[r4].b
  FFF08109  FCDB52            scgeu.l r5
  FFF0810C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF08112  EF57              mov.l   r5, r7
  FFF08114  5A45B105          movu.b  5B1h[r4], r5
  FFF08118  EF18              mov.l   r1, r8
  FFF0811A  6626              mov.l   #2, r6
  FFF0811C  6105              cmp     #0, r5
  FFF0811E  2136              bne.b   loc_FFF08154  ; XREF OUT: 0xFFF08154:loc_FFF08154
  FFF08120  058AB403          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF08124  6101              cmp     #0, r1
  FFF08126  212E              bne.b   loc_FFF08154  ; XREF OUT: 0xFFF08154:loc_FFF08154
  FFF08128  055CD7FF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF0812C  6101              cmp     #0, r1
  FFF0812E  200C              beq.b   loc_FFF0813A  ; XREF OUT: 0xFFF0813A:loc_FFF0813A
  FFF08130  05046803          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF08134  05DE6803          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF08138  2E1A              bra.b   loc_FFF08152  ; XREF OUT: 0xFFF08152:loc_FFF08152
loc_FFF0813A:
  ; XREF IN: 0xFFF0812E(Code_Near_Jump)
  FFF0813A  6612              mov.l   #1, r2
  FFF0813C  5B81              movu.b  r8, r1
  FFF0813E  05741E03          bsr.a   sub_FFF39FB2  ; XREF OUT: 0xFFF39FB2:sub_FFF39FB2
  FFF08142  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF08148  F54732            btst    #7, 32h[r4].b
  FFF0814B  14                beq.s   loc_FFF0814F  ; XREF OUT: 0xFFF0814F:loc_FFF0814F
  FFF0814C  6606              mov.l   #0, r6
  FFF0814E  0E                bra.s   loc_FFF08154  ; XREF OUT: 0xFFF08154:loc_FFF08154
loc_FFF0814F:
  ; XREF IN: 0xFFF0814B(Code_Near_Jump)
  FFF0814F  6107              cmp     #0, r7
  FFF08151  13                beq.s   loc_FFF08154  ; XREF OUT: 0xFFF08154:loc_FFF08154
loc_FFF08152:
  ; XREF IN: 0xFFF08138(Code_Near_Jump)
  FFF08152  6616              mov.l   #1, r6
loc_FFF08154:
  ; XREF IN: 0xFFF0811E(Code_Near_Jump), 0xFFF08126(Code_Near_Jump), 0xFFF0814E(Code_Near_Jump), 0xFFF08151(Code_Near_Jump)
  FFF08154  EF61              mov.l   r6, r1
  FFF08156  3F6803            rtsd    #0Ch, r6-r8
