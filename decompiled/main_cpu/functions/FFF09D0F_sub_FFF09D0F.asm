; ============================================================================
; Function: sub_FFF09D0F
; Address:  0xFFF09D0F - 0xFFF09D8E (size=127 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF0736E (sub_FFF0736E) [Code_Near_Call]
;   -> 0xFFF0744C (sub_FFF0744C) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
; ============================================================================

sub_FFF09D0F:
  ; XREF IN: 0xFFF7DC04(Data_Offset)
  FFF09D0F  6602              mov.l   #0, r2
  FFF09D11  5B11              movu.b  r1, r1
  FFF09D13  0D                bra.s   loc_FFF09D18  ; XREF OUT: 0xFFF09D18:loc_FFF09D18
loc_FFF09D14:
  ; XREF IN: 0xFFF7DC14(Data_Offset)
  FFF09D14  6612              mov.l   #1, r2
  FFF09D16  5B11              movu.b  r1, r1
loc_FFF09D18:
  ; XREF IN: 0xFFF09D13(Code_Near_Jump)
  FFF09D18  6E68              pushm   r6-r8
  FFF09D1A  6080              sub     #8, sp
  FFF09D1C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF09D22  5A45B105          movu.b  5B1h[r4], r5
  FFF09D26  EF18              mov.l   r1, r8
  FFF09D28  EF27              mov.l   r2, r7
  FFF09D2A  6626              mov.l   #2, r6
  FFF09D2C  6105              cmp     #0, r5
  FFF09D2E  215B              bne.b   loc_FFF09D89  ; XREF OUT: 0xFFF09D89:loc_FFF09D89
  FFF09D30  057A9803          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09D34  6101              cmp     #0, r1
  FFF09D36  2153              bne.b   loc_FFF09D89  ; XREF OUT: 0xFFF09D89:loc_FFF09D89
  FFF09D38  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF09D3E  F457              btst    #7, [r5].b
  FFF09D40  2149              bne.b   loc_FFF09D89  ; XREF OUT: 0xFFF09D89:loc_FFF09D89
  FFF09D42  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF09D48  EF01              mov.l   sp, r1
  FFF09D4A  5B83              movu.b  r8, r3
  FFF09D4C  3922D6            bsr.w   sub_FFF0736E  ; XREF OUT: 0xFFF0736E:sub_FFF0736E
  FFF09D4F  EF01              mov.l   sp, r1
  FFF09D51  710F04            add     #14h+var_10, sp, r15
  FFF09D54  39F8D6            bsr.w   sub_FFF0744C  ; XREF OUT: 0xFFF0744C:sub_FFF0744C
  FFF09D57  B105              movu.b  14h+var_10[sp], r5
  FFF09D59  6105              cmp     #0, r5
  FFF09D5B  212E              bne.b   loc_FFF09D89  ; XREF OUT: 0xFFF09D89:loc_FFF09D89
  FFF09D5D  5B77              movu.b  r7, r7
  FFF09D5F  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09D65  6107              cmp     #0, r7
  FFF09D67  1E                bne.s   loc_FFF09D6D  ; XREF OUT: 0xFFF09D6D:loc_FFF09D6D
  FFF09D68  C5040507          mov.b   14h+var_F[sp], 7[r4]
  FFF09D6C  0D                bra.s   loc_FFF09D71  ; XREF OUT: 0xFFF09D71:loc_FFF09D71
loc_FFF09D6D:
  ; XREF IN: 0xFFF09D67(Code_Near_Jump)
  FFF09D6D  C5040508          mov.b   14h+var_F[sp], 8[r4]
loc_FFF09D71:
  ; XREF IN: 0xFFF09D6C(Code_Near_Jump)
  FFF09D71  05875103          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF09D75  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF09D7B  594532            movu.b  32h[r4], r5
  FFF09D7E  6435              and     #3, r5
  FFF09D80  4757              cmp     r5, r7
  FFF09D82  1D                bne.s   loc_FFF09D87  ; XREF OUT: 0xFFF09D87:loc_FFF09D87
  FFF09D83  05208603          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
loc_FFF09D87:
  ; XREF IN: 0xFFF09D82(Code_Near_Jump)
  FFF09D87  6606              mov.l   #0, r6
loc_FFF09D89:
  ; XREF IN: 0xFFF09D2E(Code_Near_Jump), 0xFFF09D36(Code_Near_Jump), 0xFFF09D40(Code_Near_Jump), 0xFFF09D5B(Code_Near_Jump)
  FFF09D89  EF61              mov.l   r6, r1
  FFF09D8B  3F6805            rtsd    #14h, r6-r8
