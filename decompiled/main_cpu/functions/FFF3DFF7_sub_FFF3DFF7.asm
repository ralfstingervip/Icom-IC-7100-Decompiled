; ============================================================================
; Function: sub_FFF3DFF7
; Address:  0xFFF3DFF7 - 0xFFF3E084 (size=141 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF3DCF1 (sub_FFF3DCE6) [Code_Near_Jump]
;   <- 0xFFF3DCFF (sub_FFF35FF2) [Code_Near_Jump]
;   <- 0xFFF3DD10 (sub_FFF3DD02) [Code_Near_Jump]
;   <- 0xFFF3DDFF (sub_FFF3DDF2) [Code_Near_Call]
;   <- 0xFFF3DE38 (sub_FFF3DE2B) [Code_Near_Call]
;   <- 0xFFF3DE77 (sub_FFF3DE64) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF1AC14 (sub_FFF1AC14) [Code_Near_Call]
;   -> 0xFFF3E084 (sub_FFF3E084) [Code_Near_Call]
; ============================================================================

sub_FFF3DFF7:
  ; XREF IN: 0xFFF3DCF1(Code_Near_Jump), 0xFFF3DCFF(Code_Near_Jump), 0xFFF3DD10(Code_Near_Jump), 0xFFF3DDFF(Code_Near_Call), 0xFFF3DE38(Code_Near_Call), 0xFFF3DE77(Code_Near_Jump)
  FFF3DFF7  6E67              pushm   r6-r7
  FFF3DFF9  6080              sub     #8, sp
  FFF3DFFB  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3E001  6607              mov.l   #0, r7
  FFF3E003  F9020162D90000    mov.l   #byte_D962, 8+var_4[sp]  ; XREF OUT: 0x0000D962:byte_D962
  FFF3E00A  F80272D90000      mov.l   #byte_D972, 8+var_8[sp]  ; XREF OUT: 0x0000D972:byte_D972
  FFF3E010  F450              btst    #0, [r5].b
  FFF3E012  200D              beq.b   loc_FFF3E01F  ; XREF OUT: 0xFFF3E01F:loc_FFF3E01F
  FFF3E014  F902016ED90000    mov.l   #byte_D96E, 8+var_4[sp]  ; XREF OUT: 0x0000D96E:byte_D96E
  FFF3E01B  6636              mov.l   #3, r6
  FFF3E01D  2E2F              bra.b   loc_FFF3E04C  ; XREF OUT: 0xFFF3E04C:loc_FFF3E04C
loc_FFF3E01F:
  ; XREF IN: 0xFFF3E012(Code_Near_Jump)
  FFF3E01F  F451              btst    #1, [r5].b
  FFF3E021  16                beq.s   loc_FFF3E027  ; XREF OUT: 0xFFF3E027:loc_FFF3E027
  FFF3E022  754610            mov.l   #10h, r6
  FFF3E025  2E27              bra.b   loc_FFF3E04C  ; XREF OUT: 0xFFF3E04C:loc_FFF3E04C
loc_FFF3E027:
  ; XREF IN: 0xFFF3E021(Code_Near_Jump)
  FFF3E027  F452              btst    #2, [r5].b
  FFF3E029  211A              bne.b   loc_FFF3E043  ; XREF OUT: 0xFFF3E043:loc_FFF3E043
  FFF3E02B  F453              btst    #3, [r5].b
  FFF3E02D  2116              bne.b   loc_FFF3E043  ; XREF OUT: 0xFFF3E043:loc_FFF3E043
  FFF3E02F  EF02              mov.l   sp, r2
  FFF3E031  710104            add     #8+var_4, sp, r1
  FFF3E034  754310            mov.l   #10h, r3
  FFF3E037  05DDCBFD          bsr.a   sub_FFF1AC14  ; XREF OUT: 0xFFF1AC14:sub_FFF1AC14
  FFF3E03B  5B16              movu.b  r1, r6
  FFF3E03D  6106              cmp     #0, r6
  FFF3E03F  240D              bgtu.b  loc_FFF3E04C  ; XREF OUT: 0xFFF3E04C:loc_FFF3E04C
  FFF3E041  2E34              bra.b   loc_FFF3E075  ; XREF OUT: 0xFFF3E075:loc_FFF3E075
loc_FFF3E043:
  ; XREF IN: 0xFFF3E029(Code_Near_Jump), 0xFFF3E02D(Code_Near_Jump)
  FFF3E043  F9020171D90000    mov.l   #byte_D971, 8+var_4[sp]  ; XREF OUT: 0x0000D971:byte_D971
  FFF3E04A  6616              mov.l   #1, r6
loc_FFF3E04C:
  ; XREF IN: 0xFFF3E01D(Code_Near_Jump), 0xFFF3E025(Code_Near_Jump), 0xFFF3E03F(Code_Near_Jump)
  FFF3E04C  A80A              mov.l   8+var_4[sp], r2
  FFF3E04E  FBF262D90000      mov.l   #byte_D962, r15  ; XREF OUT: 0x0000D962:byte_D962
  FFF3E054  FF03F2            sub     r15, r2, r3
  FFF3E057  6621              mov.l   #2, r1
  FFF3E059  EF64              mov.l   r6, r4
  FFF3E05B  5B33              movu.b  r3, r3
  FFF3E05D  392700            bsr.w   sub_FFF3E084  ; XREF OUT: 0xFFF3E084:sub_FFF3E084
  FFF3E060  711700            add     #0, r1, r7
  FFF3E063  12                beq.s   loc_FFF3E06D  ; XREF OUT: 0xFFF3E06D:loc_FFF3E06D
  FFF3E064  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3E06A  F051              bset    #1, [r5].b
  FFF3E06C  09                bra.s   loc_FFF3E075  ; XREF OUT: 0xFFF3E075:loc_FFF3E075
loc_FFF3E06D:
  ; XREF IN: 0xFFF3E063(Code_Near_Jump)
  FFF3E06D  A80A              mov.l   8+var_4[sp], r2
  FFF3E06F  EC01              mov.l   8+var_8[sp], r1
  FFF3E071  EF63              mov.l   r6, r3
  FFF3E073  7F8F              smovf
loc_FFF3E075:
  ; XREF IN: 0xFFF3E041(Code_Near_Jump), 0xFFF3E06C(Code_Near_Jump)
  FFF3E075  6107              cmp     #0, r7
  FFF3E077  1A                bne.s   loc_FFF3E081  ; XREF OUT: 0xFFF3E081:loc_FFF3E081
  FFF3E078  FB4283D90000      mov.l   #byte_D983, r4  ; XREF OUT: 0x0000D983:byte_D983
  FFF3E07E  F84400            mov.b   #0, [r4]
loc_FFF3E081:
  ; XREF IN: 0xFFF3E077(Code_Near_Jump)
  FFF3E081  3F6704            rtsd    #10h, r6-r7
