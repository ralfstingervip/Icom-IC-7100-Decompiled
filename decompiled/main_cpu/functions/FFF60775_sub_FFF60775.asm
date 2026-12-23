; ============================================================================
; Function: sub_FFF60775
; Address:  0xFFF60775 - 0xFFF60D43 (size=1486 bytes, chunks=1)
; Callees (12):
;   -> 0xFFF5FFF0 (sub_FFF5FFF0) [Code_Near_Call]
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
;   -> 0xFFF5D03E (sub_FFF5D03E) [Code_Near_Call]
;   -> 0xFFF600ED (sub_FFF600ED) [Code_Near_Call]
;   -> 0xFFF601AA (sub_FFF601AA) [Code_Near_Call]
;   -> 0xFFF60206 (sub_FFF60206) [Code_Near_Call]
;   -> 0xFFF60259 (sub_FFF60259) [Code_Near_Call]
;   -> 0xFFF6032E (sub_FFF6032E) [Code_Near_Call]
;   -> 0xFFF60456 (sub_FFF60456) [Code_Near_Call]
;   -> 0xFFF604CE (sub_FFF604CE) [Code_Near_Call]
;   -> 0xFFF60606 (sub_FFF60606) [Code_Near_Call]
;   -> 0xFFF60729 (sub_FFF60729) [Code_Near_Call]
; ============================================================================

sub_FFF60775:
  ; XREF IN: 0xFFF876D0(Data_Offset)
  FFF60775  6E6D              pushm   r6-r13
  FFF60777  7200D0FE          add     #-130h, sp, sp
  FFF6077B  6605              mov.l   #0, r5
  FFF6077D  C705D8            mov.b   r5, 130h+var_58[sp]
  FFF60780  A08D              mov.l   r5, 130h+var_124[sp]
  FFF60782  A085              mov.l   r5, 130h+var_128[sp]
  FFF60784  ED055A            mov.l   130h+arg_14[sp], r5
  FFF60787  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF6078D  8105              mov.b   r5, 130h+var_12C[sp]
  FFF6078F  5A057001          movu.b  130h+arg_1C[sp], r5
  FFF60793  6602              mov.l   #0, r2
  FFF60795  C305              mov.b   r5, 130h+var_130[sp]
  FFF60797  ED0560            mov.l   130h+arg_2C[sp], r5
  FFF6079A  FB36FF            mov.l   #-1, r3
  FFF6079D  E7052D            mov.l   r5, 130h+var_7C[sp]
  FFF607A0  7F80              suntil.b
  FFF607A2  FB46FE            mov.l   #-2, r4
  FFF607A5  4334              sub     r3, r4
  FFF607A7  C704AC            mov.b   r4, 130h+var_84[sp]
  FFF607AA  ED0458            mov.l   130h+arg_C[sp], r4
  FFF607AD  6605              mov.l   #0, r5
  FFF607AF  E345              mov.l   r5, [r4]
  FFF607B1  ED0459            mov.l   130h+arg_10[sp], r4
  FFF607B4  E345              mov.l   r5, [r4]
  FFF607B6  ED045B            mov.l   130h+arg_18[sp], r4
  FFF607B9  E345              mov.l   r5, [r4]
  FFF607BB  B105              movu.b  130h+var_12C[sp], r5
  FFF607BD  6145              cmp     #4, r5
  FFF607BF  15                beq.s   loc_FFF607C4  ; XREF OUT: 0xFFF607C4:loc_FFF607C4
  FFF607C0  6115              cmp     #1, r5
  FFF607C2  2111              bne.b   loc_FFF607D3  ; XREF OUT: 0xFFF607D3:loc_FFF607D3
loc_FFF607C4:
  ; XREF IN: 0xFFF607BF(Code_Near_Jump)
  FFF607C4  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF607CA  EC45              mov.l   [r4], r5
  FFF607CC  6105              cmp     #0, r5
  FFF607CE  15                beq.s   loc_FFF607D3  ; XREF OUT: 0xFFF607D3:loc_FFF607D3
  FFF607CF  F859FFFF          mov.w   #-1, [r5]
loc_FFF607D3:
  ; XREF IN: 0xFFF607C2(Code_Near_Jump), 0xFFF607CE(Code_Near_Jump)
  FFF607D3  ED055E            mov.l   130h+arg_24[sp], r5
  FFF607D6  F85601            mov.l   #1, [r5]
  FFF607D9  6605              mov.l   #0, r5
  FFF607DB  E70537            mov.l   r5, 130h+var_54[sp]
  FFF607DE  C705D4            mov.b   r5, 130h+var_5C[sp]
  FFF607E1  ED052D            mov.l   130h+var_7C[sp], r5
  FFF607E4  762500FF          and     #-100h, r5
  FFF607E8  E7052D            mov.l   r5, 130h+var_7C[sp]
  FFF607EB  B105              movu.b  130h+var_12C[sp], r5
  FFF607ED  6145              cmp     #4, r5
  FFF607EF  2016              beq.b   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF607F1  6115              cmp     #1, r5
  FFF607F3  2012              beq.b   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF607F5  6135              cmp     #3, r5
  FFF607F7  200E              beq.b   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF607F9  6155              cmp     #5, r5
  FFF607FB  12                beq.s   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF607FC  6165              cmp     #6, r5
  FFF607FE  17                beq.s   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF607FF  6185              cmp     #8, r5
  FFF60801  14                beq.s   loc_FFF60805  ; XREF OUT: 0xFFF60805:loc_FFF60805
  FFF60802  6175              cmp     #7, r5
  FFF60804  18                bne.s   loc_FFF6080C  ; XREF OUT: 0xFFF6080C:loc_FFF6080C
loc_FFF60805:
  ; XREF IN: 0xFFF607EF(Code_Near_Jump), 0xFFF607F3(Code_Near_Jump), 0xFFF607F7(Code_Near_Jump), 0xFFF607FB(Code_Near_Jump), 0xFFF607FE(Code_Near_Jump), 0xFFF60801(Code_Near_Jump)
  FFF60805  ED0F5F            mov.l   130h+arg_28[sp], r15
  FFF60808  C5FF2021          mov.b   20h[r15], 21h[r15]
loc_FFF6080C:
  ; XREF IN: 0xFFF60804(Code_Near_Jump)
  FFF6080C  7EA0              push.l  sp
  FFF6080E  710508            add     #134h+var_12C, sp, r5
  FFF60811  7EA5              push.l  r5
  FFF60813  710510            add     #138h+var_128, sp, r5
  FFF60816  7EA5              push.l  r5
  FFF60818  710518            add     #13Ch+var_124, sp, r5
  FFF6081B  7EA5              push.l  r5
  FFF6081D  ED0D61            mov.l   140h+arg_20[sp], r13
  FFF60820  72D5183E          add     #3E18h, r13, r5
  FFF60824  E7053C            mov.l   r5, 140h+var_50[sp]
  FFF60827  7EA5              push.l  r5
  FFF60829  72D5103E          add     #3E10h, r13, r5
  FFF6082D  E7053E            mov.l   r5, 144h+var_4C[sp]
  FFF60830  7EA5              push.l  r5
  FFF60832  72D5D03D          add     #3DD0h, r13, r5
  FFF60836  E70540            mov.l   r5, 148h+var_48[sp]
  FFF60839  7EA5              push.l  r5
  FFF6083B  72D5C83D          add     #3DC8h, r13, r5
  FFF6083F  E70542            mov.l   r5, 14Ch+var_44[sp]
  FFF60842  7EA5              push.l  r5
  FFF60844  72DF883D          add     #3D88h, r13, r15
  FFF60848  E70F44            mov.l   r15, 150h+var_40[sp]
  FFF6084B  7EAF              push.l  r15
  FFF6084D  72D5803D          add     #3D80h, r13, r5
  FFF60851  E70546            mov.l   r5, 154h+var_3C[sp]
  FFF60854  7EA5              push.l  r5
  FFF60856  72DCF03C          add     #3CF0h, r13, r12
  FFF6085A  72D4403D          add     #3D40h, r13, r4
  FFF6085E  72D3383D          add     #3D38h, r13, r3
  FFF60862  72D2F83C          add     #3CF8h, r13, r2
  FFF60866  EFC1              mov.l   r12, r1
  FFF60868  E70448            mov.l   r4, 158h+var_38[sp]
  FFF6086B  E70349            mov.l   r3, 158h+var_34[sp]
  FFF6086E  E7024A            mov.l   r2, 158h+var_30[sp]
  FFF60871  397FF7            bsr.w   sub_FFF5FFF0  ; XREF OUT: 0xFFF5FFF0:sub_FFF5FFF0
  FFF60874  710028            add     #28h, sp, sp ; '('
  FFF60877  710110            add     #130h+var_120, sp, r1
  FFF6087A  A501              mov.l   r1, 130h+var_E0[sp]
  FFF6087C  F9052A37          mov.w   #37h, 130h+var_DC[sp] ; '7'
  FFF60880  3E8D00            mov.l   #0, 130h+var_BC[sp]
  FFF60883  72D6A00F          add     #0FA0h, r13, r6
  FFF60887  72D72035          add     #3520h, r13, r7
  FFF6088B  E70C42            mov.l   r12, 130h+var_28[sp]
  FFF6088E  E5004043          mov.l   130h+var_30[sp], 130h+var_24[sp]
  FFF60892  E5003F44          mov.l   130h+var_34[sp], 130h+var_20[sp]
  FFF60896  E5003E45          mov.l   130h+var_38[sp], 130h+var_1C[sp]
  FFF6089A  E5003D46          mov.l   130h+var_3C[sp], 130h+var_18[sp]
  FFF6089E  E5003C47          mov.l   130h+var_40[sp], 130h+var_14[sp]
  FFF608A2  E5003B48          mov.l   130h+var_44[sp], 130h+var_10[sp]
  FFF608A6  E5003A49          mov.l   130h+var_48[sp], 130h+var_C[sp]
  FFF608AA  E500394A          mov.l   130h+var_4C[sp], 130h+var_8[sp]
  FFF608AE  E500384B          mov.l   130h+var_50[sp], 130h+var_4[sp]
  FFF608B2  E70041            mov.l   sp, 130h+var_2C[sp]
  FFF608B5  FBB288EFF9FF      mov.l   #unk_FFF9EF88, r11  ; XREF OUT: 0xFFF9EF88:unk_FFF9EF88
  FFF608BB  FBA256F0F9FF      mov.l   #unk_FFF9F056, r10  ; XREF OUT: 0xFFF9F056:unk_FFF9F056
  FFF608C1  FB925AF0F9FF      mov.l   #unk_FFF9F05A, r9  ; XREF OUT: 0xFFF9F05A:unk_FFF9F05A
  FFF608C7  FB828CEFF9FF      mov.l   #unk_FFF9EF8C, r8  ; XREF OUT: 0xFFF9EF8C:unk_FFF9EF8C
loc_FFF608CD:
  ; XREF IN: 0xFFF60D21(Code_Near_Jump)
  FFF608CD  ED0157            mov.l   130h+arg_8[sp], r1
  FFF608D0  710248            add     #130h+var_E8, sp, r2
  FFF608D3  054F8A01          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF608D7  711C00            add     #0, r1, r12
  FFF608DA  2A05              bgt.b   loc_FFF608DF  ; XREF OUT: 0xFFF608DF:loc_FFF608DF
  FFF608DC  384A04            bra.w   loc_FFF60D26  ; XREF OUT: 0xFFF60D26:loc_FFF60D26
loc_FFF608DF:
  ; XREF IN: 0xFFF608DA(Code_Near_Jump)
  FFF608DF  FBE2A8160100      mov.l   #byte_116A8, r14  ; XREF OUT: 0x000116A8:byte_116A8
  FFF608E5  58E5              movu.b  [r14], r5
  FFF608E7  6115              cmp     #1, r5
  FFF608E9  3A3B04            beq.w   loc_FFF60D24  ; XREF OUT: 0xFFF60D24:loc_FFF60D24
  FFF608EC  AF0C              mov.l   130h+var_BC[sp], r4
  FFF608EE  590556            movu.b  130h+var_DA[sp], r5
  FFF608F1  EF4C              mov.l   r4, r12
  FFF608F3  6115              cmp     #1, r5
  FFF608F5  200F              beq.b   loc_FFF60904  ; XREF OUT: 0xFFF60904:loc_FFF60904
  FFF608F7  6125              cmp     #2, r5
  FFF608F9  3A1D01            beq.w   loc_FFF60A16  ; XREF OUT: 0xFFF60A16:loc_FFF60A16
  FFF608FC  6135              cmp     #3, r5
  FFF608FE  3A3F01            beq.w   loc_FFF60A3D  ; XREF OUT: 0xFFF60A3D:loc_FFF60A3D
  FFF60901  389C03            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60904:
  ; XREF IN: 0xFFF608F5(Code_Near_Jump)
  FFF60904  710248            add     #130h+var_E8, sp, r2
  FFF60907  71017C            add     #130h+var_B4, sp, r1
  FFF6090A  3934C7            bsr.w   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF6090D  B105              movu.b  130h+var_12C[sp], r5
  FFF6090F  6115              cmp     #1, r5
  FFF60911  2132              bne.b   loc_FFF60943  ; XREF OUT: 0xFFF60943:loc_FFF60943
  FFF60913  7205AC00          add     #130h+var_84, sp, r5
  FFF60917  7EA5              push.l  r5
  FFF60919  F50A42            push.l  134h+var_2C[sp]
  FFF6091C  ED0560            mov.l   138h+arg_24[sp], r5
  FFF6091F  7EA5              push.l  r5
  FFF60921  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60924  7EA5              push.l  r5
  FFF60926  ED055F            mov.l   140h+arg_18[sp], r5
  FFF60929  7EA5              push.l  r5
  FFF6092B  7EA6              push.l  r6
  FFF6092D  6622              mov.l   #2, r2
  FFF6092F  FB1AB004          mov.l   #4B0h, r1
  FFF60933  710360            add     #148h+var_E8, sp, r3
  FFF60936  72049400          add     #148h+var_B4, sp, r4
  FFF6093A  39B3F7            bsr.w   sub_FFF600ED  ; XREF OUT: 0xFFF600ED:sub_FFF600ED
  FFF6093D  710018            add     #18h, sp, sp
  FFF60940  385D03            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60943:
  ; XREF IN: 0xFFF60911(Code_Near_Jump)
  FFF60943  6125              cmp     #2, r5
  FFF60945  211E              bne.b   loc_FFF60963  ; XREF OUT: 0xFFF60963:loc_FFF60963
  FFF60947  F50A41            push.l  130h+var_2C[sp]
  FFF6094A  ED055A            mov.l   134h+arg_10[sp], r5
  FFF6094D  7EA5              push.l  r5
  FFF6094F  ED045D            mov.l   138h+arg_18[sp], r4
  FFF60952  710150            add     #138h+var_E8, sp, r1
  FFF60955  72028400          add     #138h+var_B4, sp, r2
  FFF60959  EF73              mov.l   r7, r3
  FFF6095B  394FF8            bsr.w   sub_FFF601AA  ; XREF OUT: 0xFFF601AA:sub_FFF601AA
  FFF6095E  6280              add     #8, sp
  FFF60960  383D03            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60963:
  ; XREF IN: 0xFFF60945(Code_Near_Jump)
  FFF60963  6135              cmp     #3, r5
  FFF60965  2128              bne.b   loc_FFF6098D  ; XREF OUT: 0xFFF6098D:loc_FFF6098D
  FFF60967  F50A41            push.l  130h+var_2C[sp]
  FFF6096A  ED055F            mov.l   134h+arg_24[sp], r5
  FFF6096D  7EA5              push.l  r5
  FFF6096F  ED055B            mov.l   138h+arg_10[sp], r5
  FFF60972  7EA5              push.l  r5
  FFF60974  ED055E            mov.l   13Ch+arg_18[sp], r5
  FFF60977  7EA5              push.l  r5
  FFF60979  72058C00          add     #140h+var_B4, sp, r5
  FFF6097D  7EA5              push.l  r5
  FFF6097F  6623              mov.l   #2, r3
  FFF60981  FB2AB004          mov.l   #4B0h, r2
  FFF60985  71045C            add     #144h+var_E8, sp, r4
  FFF60988  EFB1              mov.l   r11, r1
  FFF6098A  388300            bra.w   loc_FFF60A0D  ; XREF OUT: 0xFFF60A0D:loc_FFF60A0D
loc_FFF6098D:
  ; XREF IN: 0xFFF60965(Code_Near_Jump)
  FFF6098D  6155              cmp     #5, r5
  FFF6098F  2011              beq.b   loc_FFF609A0  ; XREF OUT: 0xFFF609A0:loc_FFF609A0
  FFF60991  6165              cmp     #6, r5
  FFF60993  200D              beq.b   loc_FFF609A0  ; XREF OUT: 0xFFF609A0:loc_FFF609A0
  FFF60995  6185              cmp     #8, r5
  FFF60997  202E              beq.b   loc_FFF609C5  ; XREF OUT: 0xFFF609C5:loc_FFF609C5
  FFF60999  6175              cmp     #7, r5
  FFF6099B  204F              beq.b   loc_FFF609EA  ; XREF OUT: 0xFFF609EA:loc_FFF609EA
  FFF6099D  380003            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF609A0:
  ; XREF IN: 0xFFF6098F(Code_Near_Jump), 0xFFF60993(Code_Near_Jump)
  FFF609A0  F50A41            push.l  130h+var_2C[sp]
  FFF609A3  ED055F            mov.l   134h+arg_24[sp], r5
  FFF609A6  7EA5              push.l  r5
  FFF609A8  ED055B            mov.l   138h+arg_10[sp], r5
  FFF609AB  7EA5              push.l  r5
  FFF609AD  ED055E            mov.l   13Ch+arg_18[sp], r5
  FFF609B0  7EA5              push.l  r5
  FFF609B2  72058C00          add     #140h+var_B4, sp, r5
  FFF609B6  7EA5              push.l  r5
  FFF609B8  6623              mov.l   #2, r3
  FFF609BA  FB2AB004          mov.l   #4B0h, r2
  FFF609BE  71045C            add     #144h+var_E8, sp, r4
  FFF609C1  EF81              mov.l   r8, r1
  FFF609C3  2E4A              bra.b   loc_FFF60A0D  ; XREF OUT: 0xFFF60A0D:loc_FFF60A0D
loc_FFF609C5:
  ; XREF IN: 0xFFF60997(Code_Near_Jump)
  FFF609C5  F50A41            push.l  130h+var_2C[sp]
  FFF609C8  ED055F            mov.l   134h+arg_24[sp], r5
  FFF609CB  7EA5              push.l  r5
  FFF609CD  ED055B            mov.l   138h+arg_10[sp], r5
  FFF609D0  7EA5              push.l  r5
  FFF609D2  ED055E            mov.l   13Ch+arg_18[sp], r5
  FFF609D5  7EA5              push.l  r5
  FFF609D7  72058C00          add     #140h+var_B4, sp, r5
  FFF609DB  7EA5              push.l  r5
  FFF609DD  6623              mov.l   #2, r3
  FFF609DF  FB2AB004          mov.l   #4B0h, r2
  FFF609E3  71045C            add     #144h+var_E8, sp, r4
  FFF609E6  EFA1              mov.l   r10, r1
  FFF609E8  2E25              bra.b   loc_FFF60A0D  ; XREF OUT: 0xFFF60A0D:loc_FFF60A0D
loc_FFF609EA:
  ; XREF IN: 0xFFF6099B(Code_Near_Jump)
  FFF609EA  F50A41            push.l  130h+var_2C[sp]
  FFF609ED  ED055F            mov.l   134h+arg_24[sp], r5
  FFF609F0  7EA5              push.l  r5
  FFF609F2  ED055B            mov.l   138h+arg_10[sp], r5
  FFF609F5  7EA5              push.l  r5
  FFF609F7  ED055E            mov.l   13Ch+arg_18[sp], r5
  FFF609FA  7EA5              push.l  r5
  FFF609FC  72058C00          add     #140h+var_B4, sp, r5
  FFF60A00  7EA5              push.l  r5
  FFF60A02  6623              mov.l   #2, r3
  FFF60A04  FB2AB004          mov.l   #4B0h, r2
  FFF60A08  71045C            add     #144h+var_E8, sp, r4
  FFF60A0B  EF91              mov.l   r9, r1
loc_FFF60A0D:
  ; XREF IN: 0xFFF6098A(Code_Near_Jump), 0xFFF609C3(Code_Near_Jump), 0xFFF609E8(Code_Near_Jump)
  FFF60A0D  39F9F7            bsr.w   sub_FFF60206  ; XREF OUT: 0xFFF60206:sub_FFF60206
  FFF60A10  710014            add     #14h, sp, sp
  FFF60A13  388A02            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60A16:
  ; XREF IN: 0xFFF608F9(Code_Near_Jump)
  FFF60A16  B105              movu.b  130h+var_12C[sp], r5
  FFF60A18  6115              cmp     #1, r5
  FFF60A1A  3B8302            bne.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
  FFF60A1D  F50A41            push.l  130h+var_2C[sp]
  FFF60A20  ED055F            mov.l   134h+arg_24[sp], r5
  FFF60A23  7EA5              push.l  r5
  FFF60A25  ED055A            mov.l   138h+arg_C[sp], r5
  FFF60A28  7EA5              push.l  r5
  FFF60A2A  6612              mov.l   #1, r2
  FFF60A2C  FB1AF401          mov.l   #1F4h, r1
  FFF60A30  710354            add     #13Ch+var_E8, sp, r3
  FFF60A33  EFD4              mov.l   r13, r4
  FFF60A35  3924F8            bsr.w   sub_FFF60259  ; XREF OUT: 0xFFF60259:sub_FFF60259
  FFF60A38  62C0              add     #0Ch, sp
  FFF60A3A  386302            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60A3D:
  ; XREF IN: 0xFFF608FE(Code_Near_Jump)
  FFF60A3D  E7042C            mov.l   r4, 130h+var_80[sp]
  FFF60A40  7201BC00          add     #130h+var_74, sp, r1
  FFF60A44  754315            mov.l   #15h, r3
  FFF60A47  6602              mov.l   #0, r2
  FFF60A49  7F88              sstr.b
  FFF60A4B  7201BC00          add     #130h+var_74, sp, r1
  FFF60A4F  AD02              mov.l   130h+var_E0[sp], r2
  FFF60A51  754314            mov.l   #14h, r3
  FFF60A54  7F8F              smovf
  FFF60A56  754337            mov.l   #37h, r3 ; '7'
  FFF60A59  DD052A            mov.w   130h+var_DC[sp], r5
  FFF60A5C  AD01              mov.l   130h+var_E0[sp], r1
  FFF60A5E  E7052E            mov.l   r5, 130h+var_78[sp]
  FFF60A61  6602              mov.l   #0, r2
  FFF60A63  7F88              sstr.b
  FFF60A65  FBE2E6DA0000      mov.l   #byte_DAE6, r14  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF60A6B  58E5              movu.b  [r14], r5
  FFF60A6D  F9052A37          mov.w   #37h, 130h+var_DC[sp] ; '7'
  FFF60A71  E5001E1D          mov.l   130h+var_B8[sp], 130h+var_BC[sp]
  FFF60A75  6105              cmp     #0, r5
  FFF60A77  3B2602            bne.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
  FFF60A7A  ED0157            mov.l   130h+arg_8[sp], r1
  FFF60A7D  710248            add     #130h+var_E8, sp, r2
  FFF60A80  05A28801          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF60A84  6101              cmp     #0, r1
  FFF60A86  2A05              bgt.b   loc_FFF60A8B  ; XREF OUT: 0xFFF60A8B:loc_FFF60A8B
  FFF60A88  381502            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60A8B:
  ; XREF IN: 0xFFF60A86(Code_Near_Jump)
  FFF60A8B  ED052E            mov.l   130h+var_78[sp], r5
  FFF60A8E  755514            cmp     #14h, r5
  FFF60A91  2905              blt.b   loc_FFF60A96  ; XREF OUT: 0xFFF60A96:loc_FFF60A96
  FFF60A93  380A02            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60A96:
  ; XREF IN: 0xFFF60A91(Code_Near_Jump)
  FFF60A96  590556            movu.b  130h+var_DA[sp], r5
  FFF60A99  6115              cmp     #1, r5
  FFF60A9B  11                beq.s   loc_FFF60AA4  ; XREF OUT: 0xFFF60AA4:loc_FFF60AA4
  FFF60A9C  6125              cmp     #2, r5
  FFF60A9E  3ABE01            beq.w   loc_FFF60C5C  ; XREF OUT: 0xFFF60C5C:loc_FFF60C5C
  FFF60AA1  38FC01            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60AA4:
  ; XREF IN: 0xFFF60A9B(Code_Near_Jump)
  FFF60AA4  710248            add     #130h+var_E8, sp, r2
  FFF60AA7  71017C            add     #130h+var_B4, sp, r1
  FFF60AAA  3994C5            bsr.w   sub_FFF5D03E  ; XREF OUT: 0xFFF5D03E:sub_FFF5D03E
  FFF60AAD  B105              movu.b  130h+var_12C[sp], r5
  FFF60AAF  6115              cmp     #1, r5
  FFF60AB1  2022              beq.b   loc_FFF60AD3  ; XREF OUT: 0xFFF60AD3:loc_FFF60AD3
  FFF60AB3  6125              cmp     #2, r5
  FFF60AB5  2066              beq.b   loc_FFF60B1B  ; XREF OUT: 0xFFF60B1B:loc_FFF60B1B
  FFF60AB7  6135              cmp     #3, r5
  FFF60AB9  3A8B00            beq.w   loc_FFF60B44  ; XREF OUT: 0xFFF60B44:loc_FFF60B44
  FFF60ABC  6155              cmp     #5, r5
  FFF60ABE  3ABE00            beq.w   loc_FFF60B7C  ; XREF OUT: 0xFFF60B7C:loc_FFF60B7C
  FFF60AC1  6165              cmp     #6, r5
  FFF60AC3  3AF100            beq.w   loc_FFF60BB4  ; XREF OUT: 0xFFF60BB4:loc_FFF60BB4
  FFF60AC6  6185              cmp     #8, r5
  FFF60AC8  3A2301            beq.w   loc_FFF60BEB  ; XREF OUT: 0xFFF60BEB:loc_FFF60BEB
  FFF60ACB  6175              cmp     #7, r5
  FFF60ACD  3A5501            beq.w   loc_FFF60C22  ; XREF OUT: 0xFFF60C22:loc_FFF60C22
  FFF60AD0  38CD01            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60AD3:
  ; XREF IN: 0xFFF60AB1(Code_Near_Jump)
  FFF60AD3  7205BC00          add     #130h+var_74, sp, r5
  FFF60AD7  7EA5              push.l  r5
  FFF60AD9  7205B000          add     #134h+var_84, sp, r5
  FFF60ADD  7EA5              push.l  r5
  FFF60ADF  F50A43            push.l  138h+var_2C[sp]
  FFF60AE2  7205C400          add     #13Ch+var_78, sp, r5
  FFF60AE6  7EA5              push.l  r5
  FFF60AE8  ED0562            mov.l   140h+arg_24[sp], r5
  FFF60AEB  7EA5              push.l  r5
  FFF60AED  ED055E            mov.l   144h+arg_10[sp], r5
  FFF60AF0  7EA5              push.l  r5
  FFF60AF2  ED0561            mov.l   148h+arg_18[sp], r5
  FFF60AF5  7EA5              push.l  r5
  FFF60AF7  7205D000          add     #14Ch+var_7C, sp, r5
  FFF60AFB  7EA5              push.l  r5
  FFF60AFD  7205D000          add     #150h+var_80, sp, r5
  FFF60B01  7EA5              push.l  r5
  FFF60B03  7EA6              push.l  r6
  FFF60B05  6622              mov.l   #2, r2
  FFF60B07  FB1AB004          mov.l   #4B0h, r1
  FFF60B0B  710370            add     #158h+var_E8, sp, r3
  FFF60B0E  7204A400          add     #158h+var_B4, sp, r4
  FFF60B12  391CF8            bsr.w   sub_FFF6032E  ; XREF OUT: 0xFFF6032E:sub_FFF6032E
  FFF60B15  710028            add     #28h, sp, sp ; '('
  FFF60B18  388501            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60B1B:
  ; XREF IN: 0xFFF60AB5(Code_Near_Jump)
  FFF60B1B  F50A41            push.l  130h+var_2C[sp]
  FFF60B1E  7205C000          add     #134h+var_74, sp, r5
  FFF60B22  7EA5              push.l  r5
  FFF60B24  ED055B            mov.l   138h+arg_10[sp], r5
  FFF60B27  7EA5              push.l  r5
  FFF60B29  7205BC00          add     #13Ch+var_80, sp, r5
  FFF60B2D  7EA5              push.l  r5
  FFF60B2F  ED045F            mov.l   140h+arg_18[sp], r4
  FFF60B32  710158            add     #140h+var_E8, sp, r1
  FFF60B35  72028C00          add     #140h+var_B4, sp, r2
  FFF60B39  EF73              mov.l   r7, r3
  FFF60B3B  391BF9            bsr.w   sub_FFF60456  ; XREF OUT: 0xFFF60456:sub_FFF60456
  FFF60B3E  710010            add     #10h, sp, sp
  FFF60B41  385C01            bra.w   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
loc_FFF60B44:
  ; XREF IN: 0xFFF60AB9(Code_Near_Jump)
  FFF60B44  7205BC00          add     #130h+var_74, sp, r5
  FFF60B48  7EA5              push.l  r5
  FFF60B4A  7205BC00          add     #134h+var_78, sp, r5
  FFF60B4E  7EA5              push.l  r5
  FFF60B50  ED0560            mov.l   138h+arg_24[sp], r5
  FFF60B53  7EA5              push.l  r5
  FFF60B55  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60B58  7EA5              push.l  r5
  FFF60B5A  7205C000          add     #140h+var_80, sp, r5
  FFF60B5E  7EA5              push.l  r5
  FFF60B60  ED0560            mov.l   144h+arg_18[sp], r5
  FFF60B63  7EA5              push.l  r5
  FFF60B65  710524            add     #148h+var_124, sp, r5
  FFF60B68  7EA5              push.l  r5
  FFF60B6A  F50A4A            push.l  14Ch+var_24[sp]
  FFF60B6D  710268            add     #150h+var_E8, sp, r2
  FFF60B70  72039C00          add     #150h+var_B4, sp, r3
  FFF60B74  EFB1              mov.l   r11, r1
  FFF60B76  ED044A            mov.l   150h+var_28[sp], r4
  FFF60B79  38DE00            bra.w   loc_FFF60C57  ; XREF OUT: 0xFFF60C57:loc_FFF60C57
loc_FFF60B7C:
  ; XREF IN: 0xFFF60ABE(Code_Near_Jump)
  FFF60B7C  7205BC00          add     #130h+var_74, sp, r5
  FFF60B80  7EA5              push.l  r5
  FFF60B82  7205BC00          add     #134h+var_78, sp, r5
  FFF60B86  7EA5              push.l  r5
  FFF60B88  ED0560            mov.l   138h+arg_24[sp], r5
  FFF60B8B  7EA5              push.l  r5
  FFF60B8D  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60B90  7EA5              push.l  r5
  FFF60B92  7205C000          add     #140h+var_80, sp, r5
  FFF60B96  7EA5              push.l  r5
  FFF60B98  ED0560            mov.l   144h+arg_18[sp], r5
  FFF60B9B  7EA5              push.l  r5
  FFF60B9D  710524            add     #148h+var_124, sp, r5
  FFF60BA0  7EA5              push.l  r5
  FFF60BA2  F50A4C            push.l  14Ch+var_1C[sp]
  FFF60BA5  710268            add     #150h+var_E8, sp, r2
  FFF60BA8  72039C00          add     #150h+var_B4, sp, r3
  FFF60BAC  EF81              mov.l   r8, r1
  FFF60BAE  ED044C            mov.l   150h+var_20[sp], r4
  FFF60BB1  38A600            bra.w   loc_FFF60C57  ; XREF OUT: 0xFFF60C57:loc_FFF60C57
loc_FFF60BB4:
  ; XREF IN: 0xFFF60AC3(Code_Near_Jump)
  FFF60BB4  7205BC00          add     #130h+var_74, sp, r5
  FFF60BB8  7EA5              push.l  r5
  FFF60BBA  7205BC00          add     #134h+var_78, sp, r5
  FFF60BBE  7EA5              push.l  r5
  FFF60BC0  ED0560            mov.l   138h+arg_24[sp], r5
  FFF60BC3  7EA5              push.l  r5
  FFF60BC5  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60BC8  7EA5              push.l  r5
  FFF60BCA  7205C000          add     #140h+var_80, sp, r5
  FFF60BCE  7EA5              push.l  r5
  FFF60BD0  ED0560            mov.l   144h+arg_18[sp], r5
  FFF60BD3  7EA5              push.l  r5
  FFF60BD5  710524            add     #148h+var_124, sp, r5
  FFF60BD8  7EA5              push.l  r5
  FFF60BDA  F50A4E            push.l  14Ch+var_14[sp]
  FFF60BDD  710268            add     #150h+var_E8, sp, r2
  FFF60BE0  72039C00          add     #150h+var_B4, sp, r3
  FFF60BE4  EF81              mov.l   r8, r1
  FFF60BE6  ED044E            mov.l   150h+var_18[sp], r4
  FFF60BE9  2E6E              bra.b   loc_FFF60C57  ; XREF OUT: 0xFFF60C57:loc_FFF60C57
loc_FFF60BEB:
  ; XREF IN: 0xFFF60AC8(Code_Near_Jump)
  FFF60BEB  7205BC00          add     #130h+var_74, sp, r5
  FFF60BEF  7EA5              push.l  r5
  FFF60BF1  7205BC00          add     #134h+var_78, sp, r5
  FFF60BF5  7EA5              push.l  r5
  FFF60BF7  ED0560            mov.l   138h+arg_24[sp], r5
  FFF60BFA  7EA5              push.l  r5
  FFF60BFC  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60BFF  7EA5              push.l  r5
  FFF60C01  7205C000          add     #140h+var_80, sp, r5
  FFF60C05  7EA5              push.l  r5
  FFF60C07  ED0560            mov.l   144h+arg_18[sp], r5
  FFF60C0A  7EA5              push.l  r5
  FFF60C0C  710524            add     #148h+var_124, sp, r5
  FFF60C0F  7EA5              push.l  r5
  FFF60C11  F50A50            push.l  14Ch+var_C[sp]
  FFF60C14  710268            add     #150h+var_E8, sp, r2
  FFF60C17  72039C00          add     #150h+var_B4, sp, r3
  FFF60C1B  EFA1              mov.l   r10, r1
  FFF60C1D  ED0450            mov.l   150h+var_10[sp], r4
  FFF60C20  2E37              bra.b   loc_FFF60C57  ; XREF OUT: 0xFFF60C57:loc_FFF60C57
loc_FFF60C22:
  ; XREF IN: 0xFFF60ACD(Code_Near_Jump)
  FFF60C22  7205BC00          add     #130h+var_74, sp, r5
  FFF60C26  7EA5              push.l  r5
  FFF60C28  7205BC00          add     #134h+var_78, sp, r5
  FFF60C2C  7EA5              push.l  r5
  FFF60C2E  ED0560            mov.l   138h+arg_24[sp], r5
  FFF60C31  7EA5              push.l  r5
  FFF60C33  ED055C            mov.l   13Ch+arg_10[sp], r5
  FFF60C36  7EA5              push.l  r5
  FFF60C38  7205C000          add     #140h+var_80, sp, r5
  FFF60C3C  7EA5              push.l  r5
  FFF60C3E  ED0560            mov.l   144h+arg_18[sp], r5
  FFF60C41  7EA5              push.l  r5
  FFF60C43  710524            add     #148h+var_124, sp, r5
  FFF60C46  7EA5              push.l  r5
  FFF60C48  F50A52            push.l  14Ch+var_4[sp]
  FFF60C4B  710268            add     #150h+var_E8, sp, r2
  FFF60C4E  72039C00          add     #150h+var_B4, sp, r3
  FFF60C52  EF91              mov.l   r9, r1
  FFF60C54  ED0452            mov.l   150h+var_8[sp], r4
loc_FFF60C57:
  ; XREF IN: 0xFFF60B79(Code_Near_Jump), 0xFFF60BB1(Code_Near_Jump), 0xFFF60BE9(Code_Near_Jump), 0xFFF60C20(Code_Near_Jump)
  FFF60C57  3977F8            bsr.w   sub_FFF604CE  ; XREF OUT: 0xFFF604CE:sub_FFF604CE
  FFF60C5A  2E40              bra.b   loc_FFF60C9A  ; XREF OUT: 0xFFF60C9A:loc_FFF60C9A
loc_FFF60C5C:
  ; XREF IN: 0xFFF60A9E(Code_Near_Jump)
  FFF60C5C  B105              movu.b  130h+var_12C[sp], r5
  FFF60C5E  6115              cmp     #1, r5
  FFF60C60  213D              bne.b   loc_FFF60C9D  ; XREF OUT: 0xFFF60C9D:loc_FFF60C9D
  FFF60C62  7205D400          add     #130h+var_5C, sp, r5
  FFF60C66  7EA5              push.l  r5
  FFF60C68  7205C000          add     #134h+var_74, sp, r5
  FFF60C6C  7EA5              push.l  r5
  FFF60C6E  F50A43            push.l  138h+var_2C[sp]
  FFF60C71  ED055B            mov.l   13Ch+arg_C[sp], r5
  FFF60C74  7EA5              push.l  r5
  FFF60C76  7205C800          add     #140h+var_78, sp, r5
  FFF60C7A  7EA5              push.l  r5
  FFF60C7C  ED0563            mov.l   144h+arg_24[sp], r5
  FFF60C7F  7EA5              push.l  r5
  FFF60C81  7205C800          add     #148h+var_80, sp, r5
  FFF60C85  7EA5              push.l  r5
  FFF60C87  710524            add     #14Ch+var_128, sp, r5
  FFF60C8A  7EA5              push.l  r5
  FFF60C8C  6612              mov.l   #1, r2
  FFF60C8E  FB1AF401          mov.l   #1F4h, r1
  FFF60C92  710368            add     #150h+var_E8, sp, r3
  FFF60C95  EFD4              mov.l   r13, r4
  FFF60C97  396FF9            bsr.w   sub_FFF60606  ; XREF OUT: 0xFFF60606:sub_FFF60606
loc_FFF60C9A:
  ; XREF IN: 0xFFF60C5A(Code_Near_Jump)
  FFF60C9A  710020            add     #20h, sp, sp ; ' '
loc_FFF60C9D:
  ; XREF IN: 0xFFF60901(Code_Near_Jump), 0xFFF60940(Code_Near_Jump), 0xFFF60960(Code_Near_Jump), 0xFFF6099D(Code_Near_Jump), 0xFFF60A13(Code_Near_Jump), 0xFFF60A1A(Code_Near_Jump), 0xFFF60A3A(Code_Near_Jump), 0xFFF60A77(Code_Near_Jump), ... (+7)
  FFF60C9D  AD01              mov.l   130h+var_E0[sp], r1
  FFF60C9F  754337            mov.l   #37h, r3 ; '7'
  FFF60CA2  6602              mov.l   #0, r2
  FFF60CA4  7F88              sstr.b
  FFF60CA6  F9052A37          mov.w   #37h, 130h+var_DC[sp] ; '7'
  FFF60CAA  B105              movu.b  130h+var_12C[sp], r5
  FFF60CAC  E5001E1D          mov.l   130h+var_B8[sp], 130h+var_BC[sp]
  FFF60CB0  6145              cmp     #4, r5
  FFF60CB2  2018              beq.b   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CB4  6115              cmp     #1, r5
  FFF60CB6  2014              beq.b   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CB8  6135              cmp     #3, r5
  FFF60CBA  2010              beq.b   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CBC  6155              cmp     #5, r5
  FFF60CBE  200C              beq.b   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CC0  6165              cmp     #6, r5
  FFF60CC2  10                beq.s   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CC3  6185              cmp     #8, r5
  FFF60CC5  15                beq.s   loc_FFF60CCA  ; XREF OUT: 0xFFF60CCA:loc_FFF60CCA
  FFF60CC6  6175              cmp     #7, r5
  FFF60CC8  214F              bne.b   loc_FFF60D17  ; XREF OUT: 0xFFF60D17:loc_FFF60D17
loc_FFF60CCA:
  ; XREF IN: 0xFFF60CB2(Code_Near_Jump), 0xFFF60CB6(Code_Near_Jump), 0xFFF60CBA(Code_Near_Jump), 0xFFF60CBE(Code_Near_Jump), 0xFFF60CC2(Code_Near_Jump), 0xFFF60CC5(Code_Near_Jump)
  FFF60CCA  ED0F5F            mov.l   130h+arg_28[sp], r15
  FFF60CCD  59F120            movu.b  20h[r15], r1
  FFF60CD0  711401            add     #1, r1, r4
  FFF60CD3  5B44              movu.b  r4, r4
  FFF60CD5  EF45              mov.l   r4, r5
  FFF60CD7  FD748504          div     #4, r5
  FFF60CDB  6345              mul     #4, r5
  FFF60CDD  4354              sub     r5, r4
  FFF60CDF  5B42              movu.b  r4, r2
  FFF60CE1  45F221            cmp     21h[r15], r2
  FFF60CE4  202B              beq.b   loc_FFF60D0F  ; XREF OUT: 0xFFF60D0F:loc_FFF60D0F
  FFF60CE6  ED0537            mov.l   130h+var_54[sp], r5
  FFF60CE9  FF035C            sub     r5, r12, r3
  FFF60CEC  45F338            cmp     38h[r15], r3
  FFF60CEF  231C              bltu.b  loc_FFF60D0B  ; XREF OUT: 0xFFF60D0B:loc_FFF60D0B
  FFF60CF1  6C31              shll    #3, r1
  FFF60CF3  4BF1              add     r15, r1
  FFF60CF5  E10137            mov.l   130h+var_54[sp], [r1]
  FFF60CF8  59F420            movu.b  20h[r15], r4
  FFF60CFB  71F504            add     #4, r15, r5
  FFF60CFE  6C34              shll    #3, r4
  FFF60D00  4B45              add     r4, r5
  FFF60D02  E353              mov.l   r3, [r5]
  FFF60D04  C7F220            mov.b   r2, 20h[r15]
  FFF60D07  F904D801          mov.b   #1, 130h+var_58[sp]
loc_FFF60D0B:
  ; XREF IN: 0xFFF60CEF(Code_Near_Jump)
  FFF60D0B  E50F1E0A          mov.l   130h+var_B8[sp], 28h[r15]
loc_FFF60D0F:
  ; XREF IN: 0xFFF60CE4(Code_Near_Jump)
  FFF60D0F  E50F1E09          mov.l   130h+var_B8[sp], 24h[r15]
  FFF60D13  E5001E37          mov.l   130h+var_B8[sp], 130h+var_54[sp]
loc_FFF60D17:
  ; XREF IN: 0xFFF60CC8(Code_Near_Jump)
  FFF60D17  FBE2E6DA0000      mov.l   #byte_DAE6, r14  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF60D1D  58E5              movu.b  [r14], r5
  FFF60D1F  6105              cmp     #0, r5
  FFF60D21  3AACFB            beq.w   loc_FFF608CD  ; XREF OUT: 0xFFF608CD:loc_FFF608CD
loc_FFF60D24:
  ; XREF IN: 0xFFF608E9(Code_Near_Jump)
  FFF60D24  660C              mov.l   #0, r12
loc_FFF60D26:
  ; XREF IN: 0xFFF608DC(Code_Near_Jump)
  FFF60D26  7205D400          add     #130h+var_5C, sp, r5
  FFF60D2A  7EA5              push.l  r5
  FFF60D2C  ED0160            mov.l   134h+arg_28[sp], r1
  FFF60D2F  7204DC00          add     #134h+var_58, sp, r4
  FFF60D33  710304            add     #134h+var_130, sp, r3
  FFF60D36  710208            add     #134h+var_12C, sp, r2
  FFF60D39  39F0F9            bsr.w   sub_FFF60729  ; XREF OUT: 0xFFF60729:sub_FFF60729
  FFF60D3C  6240              add     #4, sp
  FFF60D3E  EFC1              mov.l   r12, r1
  FFF60D40  3F6D54            rtsd    #150h, r6-r13
