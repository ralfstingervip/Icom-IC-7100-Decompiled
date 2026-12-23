; ============================================================================
; Function: sub_FFF6E395
; Address:  0xFFF6E395 - 0xFFF6E39C (size=1299 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF6E38B (sub_FFF6E387) [Code_Near_Jump]
;   <- 0xFFF6E392 (sub_FFF6E38E) [Code_Near_Jump]
;   <- 0xFFF6E3A0 (sub_FFF6E39C) [Code_Near_Jump]
;   <- 0xFFF6F781 (sub_FFF6F6F8) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF6E3C4 (sub_FFF6E3C4) [Code_Near_Call]
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9F5C8: 'C:\\IC-7100\\RxLog'
;   0xFFF9F5EB: 'C:\\IC-7100\\Decode\\Rtty'
;   0xFFF9F5D9: 'C:\\IC-7100\\QsoLog'
; ============================================================================

; --- Chunk 0xFFF6E395..0xFFF6E39C ---
sub_FFF6E395:
  ; XREF IN: 0xFFF6F781(Code_Near_Call), 0xFFF87DC0(Data_Offset)
  FFF6E395  6623              mov.l   #2, r3
  FFF6E397  5B22              movu.b  r2, r2
  FFF6E399  38E2FA            bra.w   loc_FFF6DE7B  ; XREF OUT: 0xFFF6DE7B:loc_FFF6DE7B
; --- Chunk 0xFFF6DE7B..0xFFF6E387 ---
loc_FFF6DE7B:
  ; XREF IN: 0xFFF6E38B(Code_Near_Jump), 0xFFF6E392(Code_Near_Jump), 0xFFF6E399(Code_Near_Jump), 0xFFF6E3A0(Code_Near_Jump)
  FFF6DE7B  6E6D              pushm   r6-r13
  FFF6DE7D  720064FF          add     #-9Ch, sp, sp
  FFF6DE81  EF18              mov.l   r1, r8
  FFF6DE83  EF01              mov.l   sp, r1
  FFF6DE85  5B26              movu.b  r2, r6
  FFF6DE87  5B37              movu.b  r3, r7
  FFF6DE89  FBD6FF            mov.l   #-1, r13
  FFF6DE8C  056EEFFE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6DE90  6106              cmp     #0, r6
  FFF6DE92  200E              beq.b   loc_FFF6DEA0  ; XREF OUT: 0xFFF6DEA0:loc_FFF6DEA0
  FFF6DE94  6116              cmp     #1, r6
  FFF6DE96  201E              beq.b   loc_FFF6DEB4  ; XREF OUT: 0xFFF6DEB4:loc_FFF6DEB4
  FFF6DE98  6126              cmp     #2, r6
  FFF6DE9A  3A1B04            beq.w   loc_FFF6E2B5  ; XREF OUT: 0xFFF6E2B5:loc_FFF6E2B5
  FFF6DE9D  38E504            bra.w   loc_FFF6E382  ; XREF OUT: 0xFFF6E382:loc_FFF6E382
loc_FFF6DEA0:
  ; XREF IN: 0xFFF6DE92(Code_Near_Jump)
  FFF6DEA0  EC81              mov.l   [r8], r1
  FFF6DEA2  056335FF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF6DEA6  754244            mov.l   #44h, r2 ; 'D'
  FFF6DEA9  395D05            bsr.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
  FFF6DEAC  F886FF            mov.l   #-1, [r8]
  FFF6DEAF  EF1D              mov.l   r1, r13
  FFF6DEB1  38D104            bra.w   loc_FFF6E382  ; XREF OUT: 0xFFF6E382:loc_FFF6E382
loc_FFF6DEB4:
  ; XREF IN: 0xFFF6DE96(Code_Near_Jump)
  FFF6DEB4  EC85              mov.l   [r8], r5
  FFF6DEB6  7505FF            cmp     #-1, r5
  FFF6DEB9  3B0501            bne.w   loc_FFF6DFBE  ; XREF OUT: 0xFFF6DFBE:loc_FFF6DFBE
  FFF6DEBC  6107              cmp     #0, r7
  FFF6DEBE  210C              bne.b   loc_FFF6DECA  ; XREF OUT: 0xFFF6DECA:loc_FFF6DECA
  FFF6DEC0  EF03              mov.l   sp, r3
  FFF6DEC2  FB12C8F5F9FF      mov.l   #aCIc7100Rxlog, r1; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F5C8:aCIc7100Rxlog
  FFF6DEC8  2E13              bra.b   loc_FFF6DEDB  ; XREF OUT: 0xFFF6DEDB:loc_FFF6DEDB
loc_FFF6DECA:
  ; XREF IN: 0xFFF6DEBE(Code_Near_Jump)
  FFF6DECA  EF03              mov.l   sp, r3
  FFF6DECC  FB12EBF5F9FF      mov.l   #aCIc7100DecodeR, r1; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F5EB:aCIc7100DecodeR
  FFF6DED2  6117              cmp     #1, r7
  FFF6DED4  1F                bne.s   loc_FFF6DEDB  ; XREF OUT: 0xFFF6DEDB:loc_FFF6DEDB
  FFF6DED5  FB12D9F5F9FF      mov.l   #aCIc7100Qsolog, r1; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9F5D9:aCIc7100Qsolog
loc_FFF6DEDB:
  ; XREF IN: 0xFFF6DEC8(Code_Near_Jump), 0xFFF6DED4(Code_Near_Jump)
  FFF6DEDB  EF82              mov.l   r8, r2
  FFF6DEDD  050035FF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF6DEE1  754244            mov.l   #44h, r2 ; 'D'
  FFF6DEE4  392205            bsr.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
  FFF6DEE7  711D00            add     #0, r1, r13
  FFF6DEEA  3B9804            bne.w   loc_FFF6E382  ; XREF OUT: 0xFFF6E382:loc_FFF6E382
  FFF6DEED  710138            add     #0BCh+var_84, sp, r1
  FFF6DEF0  05BA86FF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6DEF4  590138            movu.b  0BCh+var_84[sp], r1
  FFF6DEF7  FB626C260000      mov.l   #byte_266C, r6  ; XREF OUT: 0x0000266C:byte_266C
  FFF6DEFD  055BCAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF01  7215D007          add     #7D0h, r1, r5
  FFF6DF05  590139            movu.b  0BCh+var_83[sp], r1
  FFF6DF08  D70523            mov.w   r5, 0BCh+var_76[sp]
  FFF6DF0B  054DCAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF0F  C70144            mov.b   r1, 0BCh+var_78[sp]
  FFF6DF12  59013A            movu.b  0BCh+var_82[sp], r1
  FFF6DF15  0543CAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF19  C70143            mov.b   r1, 0BCh+var_79[sp]
  FFF6DF1C  59013C            movu.b  0BCh+var_80[sp], r1
  FFF6DF1F  0539CAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF23  C70142            mov.b   r1, 0BCh+var_7A[sp]
  FFF6DF26  59013D            movu.b  0BCh+var_7F[sp], r1
  FFF6DF29  052FCAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF2D  C70141            mov.b   r1, 0BCh+var_7B[sp]
  FFF6DF30  59013E            movu.b  0BCh+var_7E[sp], r1
  FFF6DF33  0525CAFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6DF37  C70140            mov.b   r1, 0BCh+var_7C[sp]
  FFF6DF3A  710140            add     #0BCh+var_7C, sp, r1
  FFF6DF3D  0559CB00          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6DF41  FB4268260000      mov.l   #byte_2668, r4  ; XREF OUT: 0x00002668:byte_2668
  FFF6DF47  E341              mov.l   r1, [r4]
  FFF6DF49  3E6B00            mov.l   #0, 2Ch[r6]
  FFF6DF4C  6107              cmp     #0, r7
  FFF6DF4E  211D              bne.b   loc_FFF6DF6B  ; XREF OUT: 0xFFF6DF6B:loc_FFF6DF6B
  FFF6DF50  FB32383D0007      mov.l   #7003D38h, r3
  FFF6DF56  F93601FF          mov.l   #-1, 4[r3]
  FFF6DF5A  FB12403D0007      mov.l   #7003D40h, r1
  FFF6DF60  754340            mov.l   #40h, r3 ; '@'
  FFF6DF63  7542FF            mov.l   #-1, r2
  FFF6DF66  7F88              sstr.b
  FFF6DF68  384A03            bra.w   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
loc_FFF6DF6B:
  ; XREF IN: 0xFFF6DF4E(Code_Near_Jump)
  FFF6DF6B  6117              cmp     #1, r7
  FFF6DF6D  211D              bne.b   loc_FFF6DF8A  ; XREF OUT: 0xFFF6DF8A:loc_FFF6DF8A
  FFF6DF6F  FB32383D0007      mov.l   #7003D38h, r3
  FFF6DF75  F93613FF          mov.l   #-1, 4Ch[r3]
  FFF6DF79  FB12883D0007      mov.l   #7003D88h, r1
  FFF6DF7F  754340            mov.l   #40h, r3 ; '@'
  FFF6DF82  7542FF            mov.l   #-1, r2
  FFF6DF85  7F88              sstr.b
  FFF6DF87  382B03            bra.w   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
loc_FFF6DF8A:
  ; XREF IN: 0xFFF6DF6D(Code_Near_Jump)
  FFF6DF8A  FB32383D0007      mov.l   #7003D38h, r3
  FFF6DF90  6127              cmp     #2, r7
  FFF6DF92  2117              bne.b   loc_FFF6DFA9  ; XREF OUT: 0xFFF6DFA9:loc_FFF6DFA9
  FFF6DF94  F93625FF          mov.l   #-1, 94h[r3]
  FFF6DF98  FB12D03D0007      mov.l   #7003DD0h, r1
  FFF6DF9E  754340            mov.l   #40h, r3 ; '@'
  FFF6DFA1  7542FF            mov.l   #-1, r2
  FFF6DFA4  7F88              sstr.b
  FFF6DFA6  380C03            bra.w   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
loc_FFF6DFA9:
  ; XREF IN: 0xFFF6DF92(Code_Near_Jump)
  FFF6DFA9  F93637FF          mov.l   #-1, 0DCh[r3]
  FFF6DFAD  FB12183E0007      mov.l   #7003E18h, r1
  FFF6DFB3  754340            mov.l   #40h, r3 ; '@'
  FFF6DFB6  7542FF            mov.l   #-1, r2
  FFF6DFB9  7F88              sstr.b
  FFF6DFBB  38F702            bra.w   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
loc_FFF6DFBE:
  ; XREF IN: 0xFFF6DEB9(Code_Near_Jump)
  FFF6DFBE  710548            add     #0BCh+var_74, sp, r5
  FFF6DFC1  FB226C260000      mov.l   #byte_266C, r2  ; XREF OUT: 0x0000266C:byte_266C
  FFF6DFC7  A0A5              mov.l   r5, 8[r2]
  FFF6DFC9  3D2637            mov.w   #37h, 0Ch[r2] ; '7'
  FFF6DFCC  EC81              mov.l   [r8], r1
  FFF6DFCE  05A834FF          bsr.a   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF6DFD2  39F203            bsr.w   sub_FFF6E3C4  ; XREF OUT: 0xFFF6E3C4:sub_FFF6E3C4
  FFF6DFD5  6101              cmp     #0, r1
  FFF6DFD7  3BC402            bne.w   loc_FFF6E29B  ; XREF OUT: 0xFFF6E29B:loc_FFF6E29B
  FFF6DFDA  FB926C260000      mov.l   #byte_266C, r9  ; XREF OUT: 0x0000266C:byte_266C
  FFF6DFE0  59940E            movu.b  0Eh[r9], r4
  FFF6DFE3  660D              mov.l   #0, r13
  FFF6DFE5  6134              cmp     #3, r4
  FFF6DFE7  3BA802            bne.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6DFEA  FB226C260000      mov.l   #byte_266C, r2  ; XREF OUT: 0x0000266C:byte_266C
  FFF6DFF0  E5200B26          mov.l   2Ch[r2], 0BCh+var_24[sp]
  FFF6DFF4  E5220C0B          mov.l   30h[r2], 2Ch[r2]
  FFF6DFF8  72048000          add     #0BCh+var_3C, sp, r4
  FFF6DFFC  99A6              mov.w   0Ch[r2], r6
  FFF6DFFE  A0A4              mov.l   r4, 8[r2]
  FFF6E000  3D2614            mov.w   #14h, 0Ch[r2]
  FFF6E003  EC81              mov.l   [r8], r1
  FFF6E005  057134FF          bsr.a   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF6E009  39BB03            bsr.w   sub_FFF6E3C4  ; XREF OUT: 0xFFF6E3C4:sub_FFF6E3C4
  FFF6E00C  6101              cmp     #0, r1
  FFF6E00E  3B8102            bne.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E011  755614            cmp     #14h, r6
  FFF6E014  2905              blt.b   loc_FFF6E019  ; XREF OUT: 0xFFF6E019:loc_FFF6E019
  FFF6E016  387902            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E019:
  ; XREF IN: 0xFFF6E014(Code_Near_Jump)
  FFF6E019  59950E            movu.b  0Eh[r9], r5
  FFF6E01C  6115              cmp     #1, r5
  FFF6E01E  3B7102            bne.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E021  FB826C260000      mov.l   #byte_266C, r8  ; XREF OUT: 0x0000266C:byte_266C
  FFF6E027  59830D            movu.b  0Dh[r8], r3
  FFF6E02A  FB2274D1F9FF      mov.l   #(aCsv_1+2Bh), r2; "CSV"  ; XREF OUT: 0xFFF9D174
  FFF6E030  FDC275            shll    #2, r7, r5
  FFF6E033  ED8102            mov.l   8[r8], r1
  FFF6E036  4B52              add     r5, r2
  FFF6E038  05A1F1FE          bsr.a   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF6E03C  6101              cmp     #0, r1
  FFF6E03E  3A5102            beq.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E041  755613            cmp     #13h, r6
  FFF6E044  2805              bge.b   loc_FFF6E049  ; XREF OUT: 0xFFF6E049:loc_FFF6E049
  FFF6E046  384902            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E049:
  ; XREF IN: 0xFFF6E044(Code_Near_Jump)
  FFF6E049  710151            add     #0BCh+var_6B, sp, r1
  FFF6E04C  6662              mov.l   #6, r2
  FFF6E04E  0522CEFA          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6E052  6101              cmp     #0, r1
  FFF6E054  3A3B02            beq.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E057  710148            add     #0BCh+var_74, sp, r1
  FFF6E05A  6682              mov.l   #8, r2
  FFF6E05C  0514CEFA          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6E060  6101              cmp     #0, r1
  FFF6E062  3A2D02            beq.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E065  710248            add     #0BCh+var_74, sp, r2
  FFF6E068  72019400          add     #0BCh+var_28, sp, r1
  FFF6E06C  6643              mov.l   #4, r3
  FFF6E06E  05A3CEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E072  590494            movu.b  0BCh+var_28[sp], r4
  FFF6E075  71024C            add     #0BCh+var_70, sp, r2
  FFF6E078  751464            mul     #64h, r4 ; 'd'
  FFF6E07B  490495            add     0BCh+var_27[sp], r4
  FFF6E07E  D70423            mov.w   r4, 0BCh+var_76[sp]
  FFF6E081  710144            add     #0BCh+var_78, sp, r1
  FFF6E084  6623              mov.l   #2, r3
  FFF6E086  058BCEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E08A  71024E            add     #0BCh+var_6E, sp, r2
  FFF6E08D  710143            add     #0BCh+var_79, sp, r1
  FFF6E090  6623              mov.l   #2, r3
  FFF6E092  057FCEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E096  710251            add     #0BCh+var_6B, sp, r2
  FFF6E099  710142            add     #0BCh+var_7A, sp, r1
  FFF6E09C  6623              mov.l   #2, r3
  FFF6E09E  0573CEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E0A2  710253            add     #0BCh+var_69, sp, r2
  FFF6E0A5  710141            add     #0BCh+var_7B, sp, r1
  FFF6E0A8  6623              mov.l   #2, r3
  FFF6E0AA  0567CEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E0AE  710255            add     #0BCh+var_67, sp, r2
  FFF6E0B1  710140            add     #0BCh+var_7C, sp, r1
  FFF6E0B4  6623              mov.l   #2, r3
  FFF6E0B6  055BCEFA          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6E0BA  710140            add     #0BCh+var_7C, sp, r1
  FFF6E0BD  05D9C900          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6E0C1  EF1B              mov.l   r1, r11
  FFF6E0C3  7501FF            cmp     #-1, r1
  FFF6E0C6  3AC901            beq.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E0C9  FB4268260000      mov.l   #byte_2668, r4  ; XREF OUT: 0x00002668:byte_2668
  FFF6E0CF  EF7C              mov.l   r7, r12
  FFF6E0D1  06844B            cmp     [r4].l, r11
  FFF6E0D4  2305              bltu.b  loc_FFF6E0D9  ; XREF OUT: 0xFFF6E0D9:loc_FFF6E0D9
  FFF6E0D6  387E00            bra.w   loc_FFF6E154  ; XREF OUT: 0xFFF6E154:loc_FFF6E154
loc_FFF6E0D9:
  ; XREF IN: 0xFFF6E0D4(Code_Near_Jump)
  FFF6E0D9  610C              cmp     #0, r12
  FFF6E0DB  211E              bne.b   loc_FFF6E0F9  ; XREF OUT: 0xFFF6E0F9:loc_FFF6E0F9
  FFF6E0DD  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E0E3  A83D              mov.l   4[r3], r5
  FFF6E0E5  7505FF            cmp     #-1, r5
  FFF6E0E8  10                beq.s   loc_FFF6E0F0  ; XREF OUT: 0xFFF6E0F0:loc_FFF6E0F0
  FFF6E0E9  47B5              cmp     r11, r5
  FFF6E0EB  2305              bltu.b  loc_FFF6E0F0  ; XREF OUT: 0xFFF6E0F0:loc_FFF6E0F0
  FFF6E0ED  38A201            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E0F0:
  ; XREF IN: 0xFFF6E0E8(Code_Near_Jump), 0xFFF6E0EB(Code_Near_Jump)
  FFF6E0F0  E10326            mov.l   0BCh+var_24[sp], [r3]
  FFF6E0F3  E73B01            mov.l   r11, 4[r3]
  FFF6E0F6  389901            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E0F9:
  ; XREF IN: 0xFFF6E0DB(Code_Near_Jump)
  FFF6E0F9  611C              cmp     #1, r12
  FFF6E0FB  211F              bne.b   loc_FFF6E11A  ; XREF OUT: 0xFFF6E11A:loc_FFF6E11A
  FFF6E0FD  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E103  ACBD              mov.l   4Ch[r3], r5
  FFF6E105  7505FF            cmp     #-1, r5
  FFF6E108  10                beq.s   loc_FFF6E110  ; XREF OUT: 0xFFF6E110:loc_FFF6E110
  FFF6E109  47B5              cmp     r11, r5
  FFF6E10B  2305              bltu.b  loc_FFF6E110  ; XREF OUT: 0xFFF6E110:loc_FFF6E110
  FFF6E10D  388201            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E110:
  ; XREF IN: 0xFFF6E108(Code_Near_Jump), 0xFFF6E10B(Code_Near_Jump)
  FFF6E110  E5032612          mov.l   0BCh+var_24[sp], 48h[r3]
  FFF6E114  E73B13            mov.l   r11, 4Ch[r3]
  FFF6E117  387801            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E11A:
  ; XREF IN: 0xFFF6E0FB(Code_Near_Jump)
  FFF6E11A  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E120  612C              cmp     #2, r12
  FFF6E122  211A              bne.b   loc_FFF6E13C  ; XREF OUT: 0xFFF6E13C:loc_FFF6E13C
  FFF6E124  ED3525            mov.l   94h[r3], r5
  FFF6E127  7505FF            cmp     #-1, r5
  FFF6E12A  10                beq.s   loc_FFF6E132  ; XREF OUT: 0xFFF6E132:loc_FFF6E132
  FFF6E12B  47B5              cmp     r11, r5
  FFF6E12D  2305              bltu.b  loc_FFF6E132  ; XREF OUT: 0xFFF6E132:loc_FFF6E132
  FFF6E12F  386001            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E132:
  ; XREF IN: 0xFFF6E12A(Code_Near_Jump), 0xFFF6E12D(Code_Near_Jump)
  FFF6E132  E5032624          mov.l   0BCh+var_24[sp], 90h[r3]
  FFF6E136  E73B25            mov.l   r11, 94h[r3]
  FFF6E139  385601            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E13C:
  ; XREF IN: 0xFFF6E122(Code_Near_Jump)
  FFF6E13C  ED3537            mov.l   0DCh[r3], r5
  FFF6E13F  7505FF            cmp     #-1, r5
  FFF6E142  10                beq.s   loc_FFF6E14A  ; XREF OUT: 0xFFF6E14A:loc_FFF6E14A
  FFF6E143  47B5              cmp     r11, r5
  FFF6E145  2305              bltu.b  loc_FFF6E14A  ; XREF OUT: 0xFFF6E14A:loc_FFF6E14A
  FFF6E147  384801            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E14A:
  ; XREF IN: 0xFFF6E142(Code_Near_Jump), 0xFFF6E145(Code_Near_Jump)
  FFF6E14A  E5032636          mov.l   0BCh+var_24[sp], 0D8h[r3]
  FFF6E14E  E73B37            mov.l   r11, 0DCh[r3]
  FFF6E151  383E01            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E154:
  ; XREF IN: 0xFFF6E0D6(Code_Near_Jump)
  FFF6E154  FB22D03D0007      mov.l   #7003DD0h, r2
  FFF6E15A  FB32883D0007      mov.l   #7003D88h, r3
  FFF6E160  FB12403D0007      mov.l   #7003D40h, r1
  FFF6E166  FBF2183E0007      mov.l   #7003E18h, r15
  FFF6E16C  712A04            add     #4, r2, r10
  FFF6E16F  713904            add     #4, r3, r9
  FFF6E172  711804            add     #4, r1, r8
  FFF6E175  71F604            add     #4, r15, r6
  FFF6E178  6607              mov.l   #0, r7
loc_FFF6E17A:
  ; XREF IN: 0xFFF6E28C(Code_Near_Jump)
  FFF6E17A  717401            add     #1, r7, r4
  FFF6E17D  610C              cmp     #0, r12
  FFF6E17F  2141              bne.b   loc_FFF6E1C0  ; XREF OUT: 0xFFF6E1C0:loc_FFF6E1C0
  FFF6E181  06848B            cmp     [r8].l, r11
  FFF6E184  2305              bltu.b  loc_FFF6E189  ; XREF OUT: 0xFFF6E189:loc_FFF6E189
  FFF6E186  38F600            bra.w   loc_FFF6E27C  ; XREF OUT: 0xFFF6E27C:loc_FFF6E27C
loc_FFF6E189:
  ; XREF IN: 0xFFF6E184(Code_Near_Jump)
  FFF6E189  5B77              movu.b  r7, r7
  FFF6E18B  FDC376            shll    #3, r7, r6
  FFF6E18E  6217              add     #1, r7
  FFF6E190  6682              mov.l   #8, r2
  FFF6E192  FDC37F            shll    #3, r7, r15
  FFF6E195  4342              sub     r4, r2
  FFF6E197  4B16              add     r1, r6
  FFF6E199  4B1F              add     r1, r15
  FFF6E19B  5B23              movu.b  r2, r3
  FFF6E19D  6C33              shll    #3, r3
  FFF6E19F  476F              cmp     r6, r15
  FFF6E1A1  2A0A              bgt.b   loc_FFF6E1AB  ; XREF OUT: 0xFFF6E1AB:loc_FFF6E1AB
  FFF6E1A3  EFF1              mov.l   r15, r1
  FFF6E1A5  EF62              mov.l   r6, r2
  FFF6E1A7  7F8F              smovf
  FFF6E1A9  2E0E              bra.b   loc_FFF6E1B7  ; XREF OUT: 0xFFF6E1B7:loc_FFF6E1B7
loc_FFF6E1AB:
  ; XREF IN: 0xFFF6E1A1(Code_Near_Jump)
  FFF6E1AB  FF21F3            add     r15, r3, r1
  FFF6E1AE  FF2263            add     r6, r3, r2
  FFF6E1B1  6011              sub     #1, r1
  FFF6E1B3  6012              sub     #1, r2
  FFF6E1B5  7F8B              smovb
loc_FFF6E1B7:
  ; XREF IN: 0xFFF6E1A9(Code_Near_Jump)
  FFF6E1B7  E10626            mov.l   0BCh+var_24[sp], [r6]
  FFF6E1BA  E76B01            mov.l   r11, 4[r6]
  FFF6E1BD  38D200            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E1C0:
  ; XREF IN: 0xFFF6E17F(Code_Near_Jump)
  FFF6E1C0  611C              cmp     #1, r12
  FFF6E1C2  2141              bne.b   loc_FFF6E203  ; XREF OUT: 0xFFF6E203:loc_FFF6E203
  FFF6E1C4  06849B            cmp     [r9].l, r11
  FFF6E1C7  2305              bltu.b  loc_FFF6E1CC  ; XREF OUT: 0xFFF6E1CC:loc_FFF6E1CC
  FFF6E1C9  38B300            bra.w   loc_FFF6E27C  ; XREF OUT: 0xFFF6E27C:loc_FFF6E27C
loc_FFF6E1CC:
  ; XREF IN: 0xFFF6E1C7(Code_Near_Jump)
  FFF6E1CC  5B77              movu.b  r7, r7
  FFF6E1CE  FDC376            shll    #3, r7, r6
  FFF6E1D1  6217              add     #1, r7
  FFF6E1D3  6682              mov.l   #8, r2
  FFF6E1D5  FDC375            shll    #3, r7, r5
  FFF6E1D8  4342              sub     r4, r2
  FFF6E1DA  4B36              add     r3, r6
  FFF6E1DC  4B35              add     r3, r5
  FFF6E1DE  5B23              movu.b  r2, r3
  FFF6E1E0  6C33              shll    #3, r3
  FFF6E1E2  4765              cmp     r6, r5
  FFF6E1E4  2A0A              bgt.b   loc_FFF6E1EE  ; XREF OUT: 0xFFF6E1EE:loc_FFF6E1EE
  FFF6E1E6  EF51              mov.l   r5, r1
  FFF6E1E8  EF62              mov.l   r6, r2
  FFF6E1EA  7F8F              smovf
  FFF6E1EC  2E0E              bra.b   loc_FFF6E1FA  ; XREF OUT: 0xFFF6E1FA:loc_FFF6E1FA
loc_FFF6E1EE:
  ; XREF IN: 0xFFF6E1E4(Code_Near_Jump)
  FFF6E1EE  FF2153            add     r5, r3, r1
  FFF6E1F1  FF2263            add     r6, r3, r2
  FFF6E1F4  6011              sub     #1, r1
  FFF6E1F6  6012              sub     #1, r2
  FFF6E1F8  7F8B              smovb
loc_FFF6E1FA:
  ; XREF IN: 0xFFF6E1EC(Code_Near_Jump)
  FFF6E1FA  E10626            mov.l   0BCh+var_24[sp], [r6]
  FFF6E1FD  E76B01            mov.l   r11, 4[r6]
  FFF6E200  388F00            bra.w   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E203:
  ; XREF IN: 0xFFF6E1C2(Code_Near_Jump)
  FFF6E203  612C              cmp     #2, r12
  FFF6E205  213D              bne.b   loc_FFF6E242  ; XREF OUT: 0xFFF6E242:loc_FFF6E242
  FFF6E207  0684AB            cmp     [r10].l, r11
  FFF6E20A  2272              bgeu.b  loc_FFF6E27C  ; XREF OUT: 0xFFF6E27C:loc_FFF6E27C
  FFF6E20C  5B77              movu.b  r7, r7
  FFF6E20E  FDC376            shll    #3, r7, r6
  FFF6E211  6217              add     #1, r7
  FFF6E213  FDC37F            shll    #3, r7, r15
  FFF6E216  4B26              add     r2, r6
  FFF6E218  4B2F              add     r2, r15
  FFF6E21A  6682              mov.l   #8, r2
  FFF6E21C  4342              sub     r4, r2
  FFF6E21E  5B23              movu.b  r2, r3
  FFF6E220  6C33              shll    #3, r3
  FFF6E222  476F              cmp     r6, r15
  FFF6E224  2A0A              bgt.b   loc_FFF6E22E  ; XREF OUT: 0xFFF6E22E:loc_FFF6E22E
  FFF6E226  EFF1              mov.l   r15, r1
  FFF6E228  EF62              mov.l   r6, r2
  FFF6E22A  7F8F              smovf
  FFF6E22C  2E0E              bra.b   loc_FFF6E23A  ; XREF OUT: 0xFFF6E23A:loc_FFF6E23A
loc_FFF6E22E:
  ; XREF IN: 0xFFF6E224(Code_Near_Jump)
  FFF6E22E  FF21F3            add     r15, r3, r1
  FFF6E231  FF2263            add     r6, r3, r2
  FFF6E234  6011              sub     #1, r1
  FFF6E236  6012              sub     #1, r2
  FFF6E238  7F8B              smovb
loc_FFF6E23A:
  ; XREF IN: 0xFFF6E22C(Code_Near_Jump)
  FFF6E23A  E10626            mov.l   0BCh+var_24[sp], [r6]
  FFF6E23D  E76B01            mov.l   r11, 4[r6]
  FFF6E240  2E4F              bra.b   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E242:
  ; XREF IN: 0xFFF6E205(Code_Near_Jump)
  FFF6E242  06846B            cmp     [r6].l, r11
  FFF6E245  2237              bgeu.b  loc_FFF6E27C  ; XREF OUT: 0xFFF6E27C:loc_FFF6E27C
  FFF6E247  5B77              movu.b  r7, r7
  FFF6E249  FDC376            shll    #3, r7, r6
  FFF6E24C  6217              add     #1, r7
  FFF6E24E  6682              mov.l   #8, r2
  FFF6E250  6C37              shll    #3, r7
  FFF6E252  4342              sub     r4, r2
  FFF6E254  4BF6              add     r15, r6
  FFF6E256  4B7F              add     r7, r15
  FFF6E258  5B23              movu.b  r2, r3
  FFF6E25A  6C33              shll    #3, r3
  FFF6E25C  476F              cmp     r6, r15
  FFF6E25E  2A0A              bgt.b   loc_FFF6E268  ; XREF OUT: 0xFFF6E268:loc_FFF6E268
  FFF6E260  EFF1              mov.l   r15, r1
  FFF6E262  EF62              mov.l   r6, r2
  FFF6E264  7F8F              smovf
  FFF6E266  2E0E              bra.b   loc_FFF6E274  ; XREF OUT: 0xFFF6E274:loc_FFF6E274
loc_FFF6E268:
  ; XREF IN: 0xFFF6E25E(Code_Near_Jump)
  FFF6E268  FF21F3            add     r15, r3, r1
  FFF6E26B  FF2263            add     r6, r3, r2
  FFF6E26E  6011              sub     #1, r1
  FFF6E270  6012              sub     #1, r2
  FFF6E272  7F8B              smovb
loc_FFF6E274:
  ; XREF IN: 0xFFF6E266(Code_Near_Jump)
  FFF6E274  E10626            mov.l   0BCh+var_24[sp], [r6]
  FFF6E277  E76B01            mov.l   r11, 4[r6]
  FFF6E27A  2E15              bra.b   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
loc_FFF6E27C:
  ; XREF IN: 0xFFF6E186(Code_Near_Jump), 0xFFF6E1C9(Code_Near_Jump), 0xFFF6E20A(Code_Near_Jump), 0xFFF6E245(Code_Near_Jump)
  FFF6E27C  EF47              mov.l   r4, r7
  FFF6E27E  5B44              movu.b  r4, r4
  FFF6E280  6286              add     #8, r6
  FFF6E282  6288              add     #8, r8
  FFF6E284  6289              add     #8, r9
  FFF6E286  628A              add     #8, r10
  FFF6E288  6184              cmp     #8, r4
  FFF6E28A  2805              bge.b   loc_FFF6E28F  ; XREF OUT: 0xFFF6E28F:loc_FFF6E28F
  FFF6E28C  38EEFE            bra.w   loc_FFF6E17A  ; XREF OUT: 0xFFF6E17A:loc_FFF6E17A
loc_FFF6E28F:
  ; XREF IN: 0xFFF6DFE7(Code_Near_Jump), 0xFFF6E00E(Code_Near_Jump), 0xFFF6E016(Code_Near_Jump), 0xFFF6E01E(Code_Near_Jump), 0xFFF6E03E(Code_Near_Jump), 0xFFF6E046(Code_Near_Jump), 0xFFF6E054(Code_Near_Jump), 0xFFF6E062(Code_Near_Jump), ... (+14)
  FFF6E28F  FB926C260000      mov.l   #byte_266C, r9  ; XREF OUT: 0x0000266C:byte_266C
  FFF6E295  E5990C0B          mov.l   30h[r9], 2Ch[r9]
  FFF6E299  2E19              bra.b   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
loc_FFF6E29B:
  ; XREF IN: 0xFFF6DFD7(Code_Near_Jump)
  FFF6E29B  76017EB9          cmp     #-4682h, r1
  FFF6E29F  2113              bne.b   loc_FFF6E2B2  ; XREF OUT: 0xFFF6E2B2:loc_FFF6E2B2
  FFF6E2A1  EC81              mov.l   [r8], r1
  FFF6E2A3  056231FF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF6E2A7  754244            mov.l   #44h, r2 ; 'D'
  FFF6E2AA  395C01            bsr.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
  FFF6E2AD  F886FF            mov.l   #-1, [r8]
  FFF6E2B0  EF1D              mov.l   r1, r13
loc_FFF6E2B2:
  ; XREF IN: 0xFFF6DF68(Code_Near_Jump), 0xFFF6DF87(Code_Near_Jump), 0xFFF6DFA6(Code_Near_Jump), 0xFFF6DFBB(Code_Near_Jump), 0xFFF6E299(Code_Near_Jump), 0xFFF6E29F(Code_Near_Jump)
  FFF6E2B2  38D000            bra.w   loc_FFF6E382  ; XREF OUT: 0xFFF6E382:loc_FFF6E382
loc_FFF6E2B5:
  ; XREF IN: 0xFFF6DE9A(Code_Near_Jump)
  FFF6E2B5  710138            add     #0BCh+var_84, sp, r1
  FFF6E2B8  05F282FF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6E2BC  590138            movu.b  0BCh+var_84[sp], r1
  FFF6E2BF  FB626C260000      mov.l   #byte_266C, r6  ; XREF OUT: 0x0000266C:byte_266C
  FFF6E2C5  0593C6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2C9  7215D007          add     #7D0h, r1, r5
  FFF6E2CD  590139            movu.b  0BCh+var_83[sp], r1
  FFF6E2D0  D70523            mov.w   r5, 0BCh+var_76[sp]
  FFF6E2D3  0585C6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2D7  C70144            mov.b   r1, 0BCh+var_78[sp]
  FFF6E2DA  59013A            movu.b  0BCh+var_82[sp], r1
  FFF6E2DD  057BC6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2E1  C70143            mov.b   r1, 0BCh+var_79[sp]
  FFF6E2E4  59013C            movu.b  0BCh+var_80[sp], r1
  FFF6E2E7  0571C6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2EB  C70142            mov.b   r1, 0BCh+var_7A[sp]
  FFF6E2EE  59013D            movu.b  0BCh+var_7F[sp], r1
  FFF6E2F1  0567C6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2F5  C70141            mov.b   r1, 0BCh+var_7B[sp]
  FFF6E2F8  59013E            movu.b  0BCh+var_7E[sp], r1
  FFF6E2FB  055DC6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E2FF  C70140            mov.b   r1, 0BCh+var_7C[sp]
  FFF6E302  710140            add     #0BCh+var_7C, sp, r1
  FFF6E305  0591C700          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6E309  FB4268260000      mov.l   #byte_2668, r4  ; XREF OUT: 0x00002668:byte_2668
  FFF6E30F  E341              mov.l   r1, [r4]
  FFF6E311  3E6B00            mov.l   #0, 2Ch[r6]
  FFF6E314  6107              cmp     #0, r7
  FFF6E316  211C              bne.b   loc_FFF6E332  ; XREF OUT: 0xFFF6E332:loc_FFF6E332
  FFF6E318  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E31E  F93601FF          mov.l   #-1, 4[r3]
  FFF6E322  FB12403D0007      mov.l   #7003D40h, r1
  FFF6E328  754340            mov.l   #40h, r3 ; '@'
  FFF6E32B  7542FF            mov.l   #-1, r2
  FFF6E32E  7F88              sstr.b
  FFF6E330  2E50              bra.b   loc_FFF6E380  ; XREF OUT: 0xFFF6E380:loc_FFF6E380
loc_FFF6E332:
  ; XREF IN: 0xFFF6E316(Code_Near_Jump)
  FFF6E332  6117              cmp     #1, r7
  FFF6E334  211C              bne.b   loc_FFF6E350  ; XREF OUT: 0xFFF6E350:loc_FFF6E350
  FFF6E336  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E33C  F93613FF          mov.l   #-1, 4Ch[r3]
  FFF6E340  FB12883D0007      mov.l   #7003D88h, r1
  FFF6E346  754340            mov.l   #40h, r3 ; '@'
  FFF6E349  7542FF            mov.l   #-1, r2
  FFF6E34C  7F88              sstr.b
  FFF6E34E  2E32              bra.b   loc_FFF6E380  ; XREF OUT: 0xFFF6E380:loc_FFF6E380
loc_FFF6E350:
  ; XREF IN: 0xFFF6E334(Code_Near_Jump)
  FFF6E350  FB32383D0007      mov.l   #7003D38h, r3
  FFF6E356  6127              cmp     #2, r7
  FFF6E358  2116              bne.b   loc_FFF6E36E  ; XREF OUT: 0xFFF6E36E:loc_FFF6E36E
  FFF6E35A  F93625FF          mov.l   #-1, 94h[r3]
  FFF6E35E  FB12D03D0007      mov.l   #7003DD0h, r1
  FFF6E364  754340            mov.l   #40h, r3 ; '@'
  FFF6E367  7542FF            mov.l   #-1, r2
  FFF6E36A  7F88              sstr.b
  FFF6E36C  2E14              bra.b   loc_FFF6E380  ; XREF OUT: 0xFFF6E380:loc_FFF6E380
loc_FFF6E36E:
  ; XREF IN: 0xFFF6E358(Code_Near_Jump)
  FFF6E36E  F93637FF          mov.l   #-1, 0DCh[r3]
  FFF6E372  FB12183E0007      mov.l   #7003E18h, r1
  FFF6E378  754340            mov.l   #40h, r3 ; '@'
  FFF6E37B  7542FF            mov.l   #-1, r2
  FFF6E37E  7F88              sstr.b
loc_FFF6E380:
  ; XREF IN: 0xFFF6E330(Code_Near_Jump), 0xFFF6E34E(Code_Near_Jump), 0xFFF6E36C(Code_Near_Jump)
  FFF6E380  660D              mov.l   #0, r13
loc_FFF6E382:
  ; XREF IN: 0xFFF6DE9D(Code_Near_Jump), 0xFFF6DEB1(Code_Near_Jump), 0xFFF6DEEA(Code_Near_Jump), 0xFFF6E2B2(Code_Near_Jump)
  FFF6E382  EFD1              mov.l   r13, r1
  FFF6E384  3F6D2F            rtsd    #0BCh, r6-r13
