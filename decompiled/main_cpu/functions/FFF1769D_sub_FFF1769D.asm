; ============================================================================
; Function: sub_FFF1769D
; Address:  0xFFF1769D - 0xFFF17878 (size=475 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D0B (sub_FFF28C7C) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF17882 (sub_FFF17882) [Code_Near_Call]
;   -> 0xFFF1793F (sub_FFF1793F) [Code_Near_Call]
;   -> 0xFFF17D8D (sub_FFF17D8D) [Code_Near_Call]
;   -> 0xFFF17DE2 (sub_FFF17DE2) [Code_Near_Call]
;   -> 0xFFF179CE (sub_FFF179CE) [Code_Near_Call]
;   -> 0xFFF3F752 (sub_FFF3F752) [Code_Near_Call]
;   -> 0xFFF7BCA1 (sub_FFF7BCA1) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7BCD1 (sub_FFF7BCD1) [Code_Near_Call]
; ============================================================================

sub_FFF1769D:
  ; XREF IN: 0xFFF28D0B(Code_Near_Call)
  FFF1769D  6E6D              pushm   r6-r13
  FFF1769F  39E301            bsr.w   sub_FFF17882  ; XREF OUT: 0xFFF17882:sub_FFF17882
  FFF176A2  399D02            bsr.w   sub_FFF1793F  ; XREF OUT: 0xFFF1793F:sub_FFF1793F
  FFF176A5  39E806            bsr.w   sub_FFF17D8D  ; XREF OUT: 0xFFF17D8D:sub_FFF17D8D
  FFF176A8  393A07            bsr.w   sub_FFF17DE2  ; XREF OUT: 0xFFF17DE2:sub_FFF17DE2
  FFF176AB  392303            bsr.w   sub_FFF179CE  ; XREF OUT: 0xFFF179CE:sub_FFF179CE
  FFF176AE  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF176B4  F457              btst    #7, [r5].b
  FFF176B6  3BBF01            bne.w   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF176B9  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF176BF  F457              btst    #7, [r5].b
  FFF176C1  3BB401            bne.w   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF176C4  FBC2A8D50000      mov.l   #byte_D5A8, r12  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF176CA  F4C4              btst    #4, [r12].b
  FFF176CC  FCDB52            scgeu.l r5
  FFF176CF  FB92AAD50000      mov.l   #byte_D5AA, r9  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF176D5  EF5D              mov.l   r5, r13
  FFF176D7  F493              btst    #3, [r9].b
  FFF176D9  FCDB52            scgeu.l r5
  FFF176DC  EF5B              mov.l   r5, r11
  FFF176DE  FB52B4A80000      mov.l   #byte_A8B4, r5  ; XREF OUT: 0x0000A8B4:byte_A8B4
  FFF176E4  FB42B5A80000      mov.l   #byte_A8B5, r4  ; XREF OUT: 0x0000A8B5:byte_A8B5
  FFF176EA  F455              btst    #5, [r5].b
  FFF176EC  FCDB32            scgeu.l r3
  FFF176EF  F442              btst    #2, [r4].b
  FFF176F1  FCDB52            scgeu.l r5
  FFF176F4  5753              or      r5, r3
  FFF176F6  F441              btst    #1, [r4].b
  FFF176F8  FCDB52            scgeu.l r5
  FFF176FB  5753              or      r5, r3
  FFF176FD  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF17703  5851              movu.b  [r5], r1
  FFF17705  7C03              btst    #0, r3
  FFF17707  FCF0C2            bmgeu   #4, [r12].b
  FFF1770A  05488002          bsr.a   sub_FFF3F752  ; XREF OUT: 0xFFF3F752:sub_FFF3F752
  FFF1770E  FB42BAC20000      mov.l   #byte_C2BA, r4  ; XREF OUT: 0x0000C2BA:byte_C2BA
  FFF17714  FEC145            movu.b  [r1, r4], r5
  FFF17717  FB327CAEF9FF      mov.l   #unk_FFF9AE7C, r3  ; XREF OUT: 0xFFF9AE7C:unk_FFF9AE7C
  FFF1771D  FEC537            movu.b  [r5, r3], r7
  FFF17720  FB42B3A80000      mov.l   #byte_A8B3, r4  ; XREF OUT: 0x0000A8B3:byte_A8B3
  FFF17726  4447              cmp     [r4], r7
  FFF17728  2033              beq.b   loc_FFF1775B  ; XREF OUT: 0xFFF1775B:loc_FFF1775B
  FFF1772A  C347              mov.b   r7, [r4]
  FFF1772C  FB12A4A80000      mov.l   #byte_A8A4, r1  ; XREF OUT: 0x0000A8A4:byte_A8A4
  FFF17732  66C3              mov.l   #0Ch, r3
  FFF17734  6602              mov.l   #0, r2
  FFF17736  7F88              sstr.b
  FFF17738  6605              mov.l   #0, r5
  FFF1773A  FB32B0A80000      mov.l   #byte_A8B0, r3  ; XREF OUT: 0x0000A8B0:byte_A8B0
  FFF17740  C335              mov.b   r5, [r3]
  FFF17742  FB32B1A80000      mov.l   #byte_A8B1, r3  ; XREF OUT: 0x0000A8B1:byte_A8B1
  FFF17748  FB42B2A80000      mov.l   #byte_A8B2, r4  ; XREF OUT: 0x0000A8B2:byte_A8B2
  FFF1774E  C335              mov.b   r5, [r3]
  FFF17750  C345              mov.b   r5, [r4]
  FFF17752  FB52FCD90000      mov.l   #byte_D9FC, r5  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF17758  3C5300            mov.b   #0, 3[r5]
loc_FFF1775B:
  ; XREF IN: 0xFFF17728(Code_Near_Jump)
  FFF1775B  F4C4              btst    #4, [r12].b
  FFF1775D  FCDB52            scgeu.l r5
  FFF17760  EF5A              mov.l   r5, r10
  FFF17762  6107              cmp     #0, r7
  FFF17764  3AA300            beq.w   loc_FFF17807  ; XREF OUT: 0xFFF17807:loc_FFF17807
  FFF17767  FB32B2A80000      mov.l   #byte_A8B2, r3  ; XREF OUT: 0x0000A8B2:byte_A8B2
  FFF1776D  5835              movu.b  [r3], r5
  FFF1776F  FB82A4A80000      mov.l   #byte_A8A4, r8  ; XREF OUT: 0x0000A8A4:byte_A8A4
  FFF17775  4B85              add     r8, r5
  FFF17777  5856              movu.b  [r5], r6
  FFF17779  FBF2FCD90000      mov.l   #byte_D9FC, r15  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF1777F  57A6              or      r10, r6
  FFF17781  C356              mov.b   r6, [r5]
  FFF17783  59F503            movu.b  3[r15], r5
  FFF17786  6145              cmp     #4, r5
  FFF17788  2961              blt.b   loc_FFF177E9  ; XREF OUT: 0xFFF177E9:loc_FFF177E9
  FFF1778A  59F503            movu.b  3[r15], r5
  FFF1778D  6185              cmp     #8, r5
  FFF1778F  2908              blt.b   loc_FFF17797  ; XREF OUT: 0xFFF17797:loc_FFF17797
  FFF17791  F9F40304          mov.b   #4, 3[r15]
  FFF17795  2E22              bra.b   loc_FFF177B7  ; XREF OUT: 0xFFF177B7:loc_FFF177B7
loc_FFF17797:
  ; XREF IN: 0xFFF1778F(Code_Near_Jump)
  FFF17797  59F103            movu.b  3[r15], r1
  FFF1779A  05074506          bsr.a   sub_FFF7BCA1  ; XREF OUT: 0xFFF7BCA1:sub_FFF7BCA1
  FFF1779E  6603              mov.l   #0, r3
  FFF177A0  FB4200001040      mov.l   #40100000h, r4
  FFF177A6  058E4006          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF177AA  05274506          bsr.a   sub_FFF7BCD1  ; XREF OUT: 0xFFF7BCD1:sub_FFF7BCD1
  FFF177AE  FBF2FCD90000      mov.l   #byte_D9FC, r15  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF177B4  C7F103            mov.b   r1, 3[r15]
loc_FFF177B7:
  ; XREF IN: 0xFFF17795(Code_Near_Jump)
  FFF177B7  FB32B2A80000      mov.l   #byte_A8B2, r3  ; XREF OUT: 0x0000A8B2:byte_A8B2
  FFF177BD  5834              movu.b  [r3], r4
  FFF177BF  6214              add     #1, r4
  FFF177C1  EF45              mov.l   r4, r5
  FFF177C3  FC2375            div     r7, r5
  FFF177C6  4F75              mul     r7, r5
  FFF177C8  4354              sub     r5, r4
  FFF177CA  C334              mov.b   r4, [r3]
  FFF177CC  5B44              movu.b  r4, r4
  FFF177CE  4B48              add     r4, r8
  FFF177D0  5885              movu.b  [r8], r5
  FFF177D2  FB32B1A80000      mov.l   #byte_A8B1, r3  ; XREF OUT: 0x0000A8B1:byte_A8B1
  FFF177D8  C335              mov.b   r5, [r3]
  FFF177DA  FB32B0A80000      mov.l   #byte_A8B0, r3  ; XREF OUT: 0x0000A8B0:byte_A8B0
  FFF177E0  4836              add     [r3], r6
  FFF177E2  4356              sub     r5, r6
  FFF177E4  C336              mov.b   r6, [r3]
  FFF177E6  F88400            mov.b   #0, [r8]
loc_FFF177E9:
  ; XREF IN: 0xFFF17788(Code_Near_Jump)
  FFF177E9  FB32B1A80000      mov.l   #byte_A8B1, r3  ; XREF OUT: 0x0000A8B1:byte_A8B1
  FFF177EF  F430              btst    #0, [r3].b
  FFF177F1  FCEC92            bmgeu   #3, [r9].b
  FFF177F4  FB32B0A80000      mov.l   #byte_A8B0, r3  ; XREF OUT: 0x0000A8B0:byte_A8B0
  FFF177FA  5835              movu.b  [r3], r5
  FFF177FC  6105              cmp     #0, r5
  FFF177FE  15                beq.s   loc_FFF17803  ; XREF OUT: 0xFFF17803:loc_FFF17803
  FFF177FF  F092              bset    #2, [r9].b
  FFF17801  2E10              bra.b   loc_FFF17811  ; XREF OUT: 0xFFF17811:loc_FFF17811
loc_FFF17803:
  ; XREF IN: 0xFFF177FE(Code_Near_Jump)
  FFF17803  F09A              bclr    #2, [r9].b
  FFF17805  2E0C              bra.b   loc_FFF17811  ; XREF OUT: 0xFFF17811:loc_FFF17811
loc_FFF17807:
  ; XREF IN: 0xFFF17764(Code_Near_Jump)
  FFF17807  7C0A              btst    #0, r10
  FFF17809  FCEC92            bmgeu   #3, [r9].b
  FFF1780C  7C0A              btst    #0, r10
  FFF1780E  FCE892            bmgeu   #2, [r9].b
loc_FFF17811:
  ; XREF IN: 0xFFF17801(Code_Near_Jump), 0xFFF17805(Code_Near_Jump)
  FFF17811  610A              cmp     #0, r10
  FFF17813  11                beq.s   loc_FFF1781C  ; XREF OUT: 0xFFF1781C:loc_FFF1781C
  FFF17814  47DA              cmp     r13, r10
  FFF17816  16                beq.s   loc_FFF1781C  ; XREF OUT: 0xFFF1781C:loc_FFF1781C
  FFF17817  F4C7              btst    #7, [r12].b
  FFF17819  1B                bne.s   loc_FFF1781C  ; XREF OUT: 0xFFF1781C:loc_FFF1781C
  FFF1781A  F091              bset    #1, [r9].b
loc_FFF1781C:
  ; XREF IN: 0xFFF17813(Code_Near_Jump), 0xFFF17816(Code_Near_Jump), 0xFFF17819(Code_Near_Jump)
  FFF1781C  F493              btst    #3, [r9].b
  FFF1781E  FCDB52            scgeu.l r5
  FFF17821  6105              cmp     #0, r5
  FFF17823  2019              beq.b   loc_FFF1783C  ; XREF OUT: 0xFFF1783C:loc_FFF1783C
  FFF17825  47B5              cmp     r11, r5
  FFF17827  204E              beq.b   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF17829  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1782F  F045              bset    #5, [r4].b
  FFF17831  F491              btst    #1, [r9].b
  FFF17833  2042              beq.b   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF17835  F099              bclr    #1, [r9].b
  FFF17837  F044              bset    #4, [r4].b
  FFF17839  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF1783C:
  ; XREF IN: 0xFFF17823(Code_Near_Jump)
  FFF1783C  47B5              cmp     r11, r5
  FFF1783E  201D              beq.b   loc_FFF1785B  ; XREF OUT: 0xFFF1785B:loc_FFF1785B
  FFF17840  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF17846  F454              btst    #4, [r5].b
  FFF17848  200E              beq.b   loc_FFF17856  ; XREF OUT: 0xFFF17856:loc_FFF17856
  FFF1784A  FB52FCD90000      mov.l   #byte_D9FC, r5  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF17850  3C5100            mov.b   #0, 1[r5]
  FFF17853  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF17856:
  ; XREF IN: 0xFFF17848(Code_Near_Jump)
  FFF17856  F05D              bclr    #5, [r5].b
  FFF17858  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF1785B:
  ; XREF IN: 0xFFF1783E(Code_Near_Jump)
  FFF1785B  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF17861  F445              btst    #5, [r4].b
  FFF17863  2012              beq.b   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF17865  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF1786B  B03D              movu.b  1[r3], r5
  FFF1786D  6145              cmp     #4, r5
  FFF1786F  2906              blt.b   loc_FFF17875  ; XREF OUT: 0xFFF17875:loc_FFF17875
  FFF17871  F04D              bclr    #5, [r4].b
  FFF17873  F04C              bclr    #4, [r4].b
loc_FFF17875:
  ; XREF IN: 0xFFF176B6(Code_Near_Jump), 0xFFF176C1(Code_Near_Jump), 0xFFF17827(Code_Near_Jump), 0xFFF17833(Code_Near_Jump), 0xFFF17863(Code_Near_Jump), 0xFFF1786F(Code_Near_Jump)
  FFF17875  3F6D08            rtsd    #20h, r6-r13
