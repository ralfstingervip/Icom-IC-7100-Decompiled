; ============================================================================
; Function: sub_FFF19934
; Address:  0xFFF19934 - 0xFFF19982 (size=422 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF1BE06 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF28CE3 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EE6 (sub_FFF28ED0) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF18AF5 (sub_FFF18AF5) [Code_Near_Call]
;   -> 0xFFF19982 (sub_FFF19982) [Code_Near_Call]
;   -> 0xFFF199C4 (sub_FFF199C4) [Code_Near_Call]
;   -> 0xFFF199F0 (sub_FFF199F0) [Code_Near_Call]
;   -> 0xFFF19A04 (sub_FFF19A04) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF19934..0xFFF19982 ---
sub_FFF19934:
  ; XREF IN: 0xFFF1BE06(Code_Near_Call), 0xFFF28CE3(Code_Near_Call), 0xFFF28EE6(Code_Near_Call)
  FFF19934  7EA6              push.l  r6
  FFF19936  05BFF1FF          bsr.a   sub_FFF18AF5  ; XREF OUT: 0xFFF18AF5:sub_FFF18AF5
  FFF1993A  FB5240D90000      mov.l   #byte_D940, r5  ; XREF OUT: 0x0000D940:byte_D940
  FFF19940  FB4245AA0000      mov.l   #byte_AA45, r4  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF19946  F55121            btst    #1, 21h[r5].b
  FFF19949  FCDB32            scgeu.l r3
  FFF1994C  F447              btst    #7, [r4].b
  FFF1994E  FCDB52            scgeu.l r5
  FFF19951  EF36              mov.l   r3, r6
  FFF19953  4735              cmp     r3, r5
  FFF19955  2022              beq.b   loc_FFF19977  ; XREF OUT: 0xFFF19977:loc_FFF19977
  FFF19957  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1995D  F055              bset    #5, [r5].b
  FFF1995F  6106              cmp     #0, r6
  FFF19961  1D                bne.s   loc_FFF19966  ; XREF OUT: 0xFFF19966:loc_FFF19966
  FFF19962  392000            bsr.w   sub_FFF19982  ; XREF OUT: 0xFFF19982:sub_FFF19982
  FFF19965  0F                bra.s   loc_FFF1996C  ; XREF OUT: 0xFFF1996C:loc_FFF1996C
loc_FFF19966:
  ; XREF IN: 0xFFF19961(Code_Near_Jump)
  FFF19966  395E00            bsr.w   sub_FFF199C4  ; XREF OUT: 0xFFF199C4:sub_FFF199C4
  FFF19969  398700            bsr.w   sub_FFF199F0  ; XREF OUT: 0xFFF199F0:sub_FFF199F0
loc_FFF1996C:
  ; XREF IN: 0xFFF19965(Code_Near_Jump)
  FFF1996C  FB4245AA0000      mov.l   #byte_AA45, r4  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF19972  7C06              btst    #0, r6
  FFF19974  FCFC42            bmgeu   #7, [r4].b
loc_FFF19977:
  ; XREF IN: 0xFFF19955(Code_Near_Jump)
  FFF19977  6106              cmp     #0, r6
  FFF19979  1C                bne.s   loc_FFF1997D  ; XREF OUT: 0xFFF1997D:loc_FFF1997D
  FFF1997A  398A00            bsr.w   sub_FFF19A04  ; XREF OUT: 0xFFF19A04:sub_FFF19A04
loc_FFF1997D:
  ; XREF IN: 0xFFF19979(Code_Near_Jump)
  FFF1997D  7EB6              pop     r6
  FFF1997F  380F01            bra.w   loc_FFF19A8E  ; XREF OUT: 0xFFF19A8E:loc_FFF19A8E
; --- Chunk 0xFFF19A8E..0xFFF19BE6 ---
loc_FFF19A8E:
  ; XREF IN: 0xFFF1997F(Code_Near_Jump)
  FFF19A8E  6E6A              pushm   r6-r10
  FFF19A90  6080              sub     #8, sp
  FFF19A92  7FB8              clrpsw  i
loc_FFF19A94:
  ; XREF IN: 0xFFF19A99(Code_Near_Jump)
  FFF19A94  FD6A05            mvfc    psw, r5
  FFF19A97  7D05              btst    #10h, r5
  FFF19A99  21FB              bne.b   loc_FFF19A94  ; XREF OUT: 0xFFF19A94:loc_FFF19A94
  FFF19A9B  FB52C6B50000      mov.l   #byte_B5C6, r5  ; XREF OUT: 0x0000B5C6:byte_B5C6
  FFF19AA1  C050              mov.b   [r5], 18h+var_18[sp]
  FFF19AA3  C5500104          mov.b   1[r5], 18h+var_14[sp]
  FFF19AA7  7FA8              setpsw  i
  FFF19AA9  FB2247AA0000      mov.l   #byte_AA47, r2  ; XREF OUT: 0x0000AA47:byte_AA47
  FFF19AAF  B105              movu.b  18h+var_14[sp], r5
  FFF19AB1  B02C              movu.b  1[r2], r4
  FFF19AB3  5809              movu.b  18h+var_18[sp], r9
  FFF19AB5  5828              movu.b  [r2], r8
  FFF19AB7  FB32B9B50000      mov.l   #byte_B5B9, r3  ; XREF OUT: 0x0000B5B9:byte_B5B9
  FFF19ABD  FDA451            shar    #4, r5, r1
  FFF19AC0  FDA44F            shar    #4, r4, r15
  FFF19AC3  F433              btst    #3, [r3].b
  FFF19AC5  FCDB32            scgeu.l r3
  FFF19AC8  FB6246AA0000      mov.l   #byte_AA46, r6  ; XREF OUT: 0x0000AA46:byte_AA46
  FFF19ACE  6879              shlr    #7, r9
  FFF19AD0  6471              and     #7, r1
  FFF19AD2  64F5              and     #0Fh, r5
  FFF19AD4  6A78              shar    #7, r8
  FFF19AD6  647F              and     #7, r15
  FFF19AD8  64F4              and     #0Fh, r4
  FFF19ADA  EF37              mov.l   r3, r7
  FFF19ADC  4463              cmp     [r6], r3
  FFF19ADE  200C              beq.b   loc_FFF19AEA  ; XREF OUT: 0xFFF19AEA:loc_FFF19AEA
  FFF19AE0  FB32ABD50000      mov.l   #byte_D5AB, r3  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF19AE6  F035              bset    #5, [r3].b
  FFF19AE8  C367              mov.b   r7, [r6]
loc_FFF19AEA:
  ; XREF IN: 0xFFF19ADE(Code_Near_Jump)
  FFF19AEA  FB623FAA0000      mov.l   #byte_AA3F, r6  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF19AF0  EF63              mov.l   r6, r3
  FFF19AF2  6642              mov.l   #4, r2
loc_FFF19AF4:
  ; XREF IN: 0xFFF19AFB(Code_Near_Jump)
  FFF19AF4  660A              mov.l   #0, r10
  FFF19AF6  FD203A            mov.b   r10, [r3+]
  FFF19AF9  6012              sub     #1, r2
  FFF19AFB  21F9              bne.b   loc_FFF19AF4  ; XREF OUT: 0xFFF19AF4:loc_FFF19AF4
  FFF19AFD  6104              cmp     #0, r4
  FFF19AFF  2038              beq.b   loc_FFF19B37  ; XREF OUT: 0xFFF19B37:loc_FFF19B37
  FFF19B01  617F              cmp     #7, r15
  FFF19B03  201C              beq.b   loc_FFF19B1F  ; XREF OUT: 0xFFF19B1F:loc_FFF19B1F
  FFF19B05  616F              cmp     #6, r15
  FFF19B07  201A              beq.b   loc_FFF19B21  ; XREF OUT: 0xFFF19B21:loc_FFF19B21
  FFF19B09  615F              cmp     #5, r15
  FFF19B0B  201A              beq.b   loc_FFF19B25  ; XREF OUT: 0xFFF19B25:loc_FFF19B25
  FFF19B0D  614F              cmp     #4, r15
  FFF19B0F  2018              beq.b   loc_FFF19B27  ; XREF OUT: 0xFFF19B27:loc_FFF19B27
  FFF19B11  613F              cmp     #3, r15
  FFF19B13  2018              beq.b   loc_FFF19B2B  ; XREF OUT: 0xFFF19B2B:loc_FFF19B2B
  FFF19B15  611F              cmp     #1, r15
  FFF19B17  2017              beq.b   loc_FFF19B2E  ; XREF OUT: 0xFFF19B2E:loc_FFF19B2E
  FFF19B19  610F              cmp     #0, r15
  FFF19B1B  2018              beq.b   loc_FFF19B33  ; XREF OUT: 0xFFF19B33:loc_FFF19B33
  FFF19B1D  2E1A              bra.b   loc_FFF19B37  ; XREF OUT: 0xFFF19B37:loc_FFF19B37
loc_FFF19B1F:
  ; XREF IN: 0xFFF19B03(Code_Near_Jump)
  FFF19B1F  6C44              shll    #4, r4
loc_FFF19B21:
  ; XREF IN: 0xFFF19B07(Code_Near_Jump)
  FFF19B21  80E4              mov.b   r4, 2[r6]
  FFF19B23  2E14              bra.b   loc_FFF19B37  ; XREF OUT: 0xFFF19B37:loc_FFF19B37
loc_FFF19B25:
  ; XREF IN: 0xFFF19B0B(Code_Near_Jump)
  FFF19B25  6C44              shll    #4, r4
loc_FFF19B27:
  ; XREF IN: 0xFFF19B0F(Code_Near_Jump)
  FFF19B27  80EC              mov.b   r4, 3[r6]
  FFF19B29  2E0E              bra.b   loc_FFF19B37  ; XREF OUT: 0xFFF19B37:loc_FFF19B37
loc_FFF19B2B:
  ; XREF IN: 0xFFF19B13(Code_Near_Jump)
  FFF19B2B  6C44              shll    #4, r4
  FFF19B2D  0B                bra.s   loc_FFF19B30  ; XREF OUT: 0xFFF19B30:loc_FFF19B30
loc_FFF19B2E:
  ; XREF IN: 0xFFF19B17(Code_Near_Jump)
  FFF19B2E  6C14              shll    #1, r4
loc_FFF19B30:
  ; XREF IN: 0xFFF19B2D(Code_Near_Jump)
  FFF19B30  C364              mov.b   r4, [r6]
  FFF19B32  0D                bra.s   loc_FFF19B37  ; XREF OUT: 0xFFF19B37:loc_FFF19B37
loc_FFF19B33:
  ; XREF IN: 0xFFF19B1B(Code_Near_Jump)
  FFF19B33  6C44              shll    #4, r4
  FFF19B35  806C              mov.b   r4, 1[r6]
loc_FFF19B37:
  ; XREF IN: 0xFFF19AFF(Code_Near_Jump), 0xFFF19B1D(Code_Near_Jump), 0xFFF19B23(Code_Near_Jump), 0xFFF19B29(Code_Near_Jump), 0xFFF19B32(Code_Near_Jump)
  FFF19B37  6107              cmp     #0, r7
  FFF19B39  2053              beq.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
  FFF19B3B  6171              cmp     #7, r1
  FFF19B3D  201C              beq.b   loc_FFF19B59  ; XREF OUT: 0xFFF19B59:loc_FFF19B59
  FFF19B3F  6161              cmp     #6, r1
  FFF19B41  2021              beq.b   loc_FFF19B62  ; XREF OUT: 0xFFF19B62:loc_FFF19B62
  FFF19B43  6151              cmp     #5, r1
  FFF19B45  2025              beq.b   loc_FFF19B6A  ; XREF OUT: 0xFFF19B6A:loc_FFF19B6A
  FFF19B47  6141              cmp     #4, r1
  FFF19B49  202A              beq.b   loc_FFF19B73  ; XREF OUT: 0xFFF19B73:loc_FFF19B73
  FFF19B4B  6131              cmp     #3, r1
  FFF19B4D  202E              beq.b   loc_FFF19B7B  ; XREF OUT: 0xFFF19B7B:loc_FFF19B7B
  FFF19B4F  6111              cmp     #1, r1
  FFF19B51  202D              beq.b   loc_FFF19B7E  ; XREF OUT: 0xFFF19B7E:loc_FFF19B7E
  FFF19B53  6101              cmp     #0, r1
  FFF19B55  2030              beq.b   loc_FFF19B85  ; XREF OUT: 0xFFF19B85:loc_FFF19B85
  FFF19B57  2E35              bra.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B59:
  ; XREF IN: 0xFFF19B3D(Code_Near_Jump)
  FFF19B59  6C45              shll    #4, r5
  FFF19B5B  556502            or      2[r6], r5
  FFF19B5E  80E5              mov.b   r5, 2[r6]
  FFF19B60  2E2C              bra.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B62:
  ; XREF IN: 0xFFF19B41(Code_Near_Jump)
  FFF19B62  B0E4              movu.b  2[r6], r4
  FFF19B64  5754              or      r5, r4
  FFF19B66  80E4              mov.b   r4, 2[r6]
  FFF19B68  2E24              bra.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B6A:
  ; XREF IN: 0xFFF19B45(Code_Near_Jump)
  FFF19B6A  6C45              shll    #4, r5
  FFF19B6C  556503            or      3[r6], r5
  FFF19B6F  80ED              mov.b   r5, 3[r6]
  FFF19B71  2E1B              bra.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B73:
  ; XREF IN: 0xFFF19B49(Code_Near_Jump)
  FFF19B73  B0EC              movu.b  3[r6], r4
  FFF19B75  5754              or      r5, r4
  FFF19B77  80EC              mov.b   r4, 3[r6]
  FFF19B79  2E13              bra.b   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B7B:
  ; XREF IN: 0xFFF19B4D(Code_Near_Jump)
  FFF19B7B  6C45              shll    #4, r5
  FFF19B7D  0B                bra.s   loc_FFF19B80  ; XREF OUT: 0xFFF19B80:loc_FFF19B80
loc_FFF19B7E:
  ; XREF IN: 0xFFF19B51(Code_Near_Jump)
  FFF19B7E  6C15              shll    #1, r5
loc_FFF19B80:
  ; XREF IN: 0xFFF19B7D(Code_Near_Jump)
  FFF19B80  5465              or      [r6], r5
  FFF19B82  C365              mov.b   r5, [r6]
  FFF19B84  08                bra.s   loc_FFF19B8C  ; XREF OUT: 0xFFF19B8C:loc_FFF19B8C
loc_FFF19B85:
  ; XREF IN: 0xFFF19B55(Code_Near_Jump)
  FFF19B85  6C45              shll    #4, r5
  FFF19B87  556501            or      1[r6], r5
  FFF19B8A  806D              mov.b   r5, 1[r6]
loc_FFF19B8C:
  ; XREF IN: 0xFFF19B39(Code_Near_Jump), 0xFFF19B57(Code_Near_Jump), 0xFFF19B60(Code_Near_Jump), 0xFFF19B68(Code_Near_Jump), 0xFFF19B71(Code_Near_Jump), 0xFFF19B79(Code_Near_Jump), 0xFFF19B84(Code_Near_Jump)
  FFF19B8C  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF19B92  B34D              movu.b  0Dh[r4], r5
  FFF19B94  6105              cmp     #0, r5
  FFF19B96  2116              bne.b   loc_FFF19BAC  ; XREF OUT: 0xFFF19BAC:loc_FFF19BAC
  FFF19B98  05129A02          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF19B9C  6101              cmp     #0, r1
  FFF19B9E  210E              bne.b   loc_FFF19BAC  ; XREF OUT: 0xFFF19BAC:loc_FFF19BAC
  FFF19BA0  FB5243AA0000      mov.l   #byte_AA43, r5  ; XREF OUT: 0x0000AA43:byte_AA43
  FFF19BA6  7C08              btst    #0, r8
  FFF19BA8  FCFC52            bmgeu   #7, [r5].b
  FFF19BAB  09                bra.s   loc_FFF19BB4  ; XREF OUT: 0xFFF19BB4:loc_FFF19BB4
loc_FFF19BAC:
  ; XREF IN: 0xFFF19B96(Code_Near_Jump), 0xFFF19B9E(Code_Near_Jump)
  FFF19BAC  FB5243AA0000      mov.l   #byte_AA43, r5  ; XREF OUT: 0x0000AA43:byte_AA43
  FFF19BB2  F05F              bclr    #7, [r5].b
loc_FFF19BB4:
  ; XREF IN: 0xFFF19BAB(Code_Near_Jump)
  FFF19BB4  6107              cmp     #0, r7
  FFF19BB6  2024              beq.b   loc_FFF19BDA  ; XREF OUT: 0xFFF19BDA:loc_FFF19BDA
  FFF19BB8  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF19BBE  B34D              movu.b  0Dh[r4], r5
  FFF19BC0  6105              cmp     #0, r5
  FFF19BC2  2118              bne.b   loc_FFF19BDA  ; XREF OUT: 0xFFF19BDA:loc_FFF19BDA
  FFF19BC4  05E69902          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF19BC8  6101              cmp     #0, r1
  FFF19BCA  2110              bne.b   loc_FFF19BDA  ; XREF OUT: 0xFFF19BDA:loc_FFF19BDA
  FFF19BCC  FB5244AA0000      mov.l   #byte_AA44, r5  ; XREF OUT: 0x0000AA44:byte_AA44
  FFF19BD2  7C09              btst    #0, r9
  FFF19BD4  FCFC52            bmgeu   #7, [r5].b
  FFF19BD7  3F6A07            rtsd    #1Ch, r6-r10
loc_FFF19BDA:
  ; XREF IN: 0xFFF19BB6(Code_Near_Jump), 0xFFF19BC2(Code_Near_Jump), 0xFFF19BCA(Code_Near_Jump)
  FFF19BDA  FB4244AA0000      mov.l   #byte_AA44, r4  ; XREF OUT: 0x0000AA44:byte_AA44
  FFF19BE0  F84400            mov.b   #0, [r4]
  FFF19BE3  3F6A07            rtsd    #1Ch, r6-r10
