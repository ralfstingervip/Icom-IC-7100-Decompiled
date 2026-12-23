; ============================================================================
; Function: sub_FFF1366C
; Address:  0xFFF1366C - 0xFFF1374C (size=224 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CE50 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28E03 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F80 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290E5 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13669 (sub_FFF13669) [Code_Near_Call]
;   -> 0xFFF34B9F (sub_FFF34B9F) [Code_Near_Call]
; ============================================================================

sub_FFF1366C:
  ; XREF IN: 0xFFF1CE50(Code_Near_Call), 0xFFF28E03(Code_Near_Call), 0xFFF28F80(Code_Near_Call), 0xFFF290E5(Code_Near_Call)
  FFF1366C  6E68              pushm   r6-r8
  FFF1366E  6040              sub     #4, sp
  FFF13670  6606              mov.l   #0, r6
  FFF13672  6678              mov.l   #7, r8
loc_FFF13674:
  ; XREF IN: 0xFFF1371F(Code_Near_Jump)
  FFF13674  39F5FF            bsr.w   sub_FFF13669  ; XREF OUT: 0xFFF13669:sub_FFF13669
  FFF13677  E301              mov.l   r1, 4+var_4[sp]
  FFF13679  5803              movu.b  4+var_4[sp], r3
  FFF1367B  6843              shlr    #4, r3
  FFF1367D  5B33              movu.b  r3, r3
  FFF1367F  755310            cmp     #10h, r3
  FFF13682  280F              bge.b   loc_FFF13691  ; XREF OUT: 0xFFF13691:loc_FFF13691
  FFF13684  FB422C040000      mov.l   #byte_42C, r4  ; XREF OUT: 0x0000042C:byte_42C
  FFF1368A  FDC235            shll    #2, r3, r5
  FFF1368D  4B54              add     r5, r4
  FFF1368F  E341              mov.l   r1, [r4]
loc_FFF13691:
  ; XREF IN: 0xFFF13682(Code_Near_Jump)
  FFF13691  6113              cmp     #1, r3
  FFF13693  2135              bne.b   loc_FFF136C8  ; XREF OUT: 0xFFF136C8:loc_FFF136C8
  FFF13695  FBF2C22C0000      mov.l   #byte_2CC2, r15  ; XREF OUT: 0x00002CC2:byte_2CC2
  FFF1369B  B085              movu.b  4+var_2[sp], r5
  FFF1369D  5CF3              movu.w  [r15], r3
  FFF1369F  4735              cmp     r3, r5
  FFF136A1  2060              beq.b   loc_FFF13701  ; XREF OUT: 0xFFF13701:loc_FFF13701
  FFF136A3  6617              mov.l   #1, r7
  FFF136A5  76030001          cmp     #100h, r3
  FFF136A9  280B              bge.b   loc_FFF136B4  ; XREF OUT: 0xFFF136B4:loc_FFF136B4
  FFF136AB  FF0435            sub     r3, r5, r4
  FFF136AE  5B47              movu.b  r4, r7
  FFF136B0  FD745709          min     #9, r7
loc_FFF136B4:
  ; XREF IN: 0xFFF136A9(Code_Near_Jump)
  FFF136B4  D3F5              mov.w   r5, [r15]
  FFF136B6  B08E              movu.b  4+var_1[sp], r6
loc_FFF136B8:
  ; XREF IN: 0xFFF136C4(Code_Near_Jump)
  FFF136B8  6017              sub     #1, r7
  FFF136BA  EF61              mov.l   r6, r1
  FFF136BC  5B77              movu.b  r7, r7
  FFF136BE  05E11402          bsr.a   sub_FFF34B9F  ; XREF OUT: 0xFFF34B9F:sub_FFF34B9F
  FFF136C2  6107              cmp     #0, r7
  FFF136C4  21F4              bne.b   loc_FFF136B8  ; XREF OUT: 0xFFF136B8:loc_FFF136B8
  FFF136C6  2E3B              bra.b   loc_FFF13701  ; XREF OUT: 0xFFF13701:loc_FFF13701
loc_FFF136C8:
  ; XREF IN: 0xFFF13693(Code_Near_Jump)
  FFF136C8  6123              cmp     #2, r3
  FFF136CA  2037              beq.b   loc_FFF13701  ; XREF OUT: 0xFFF13701:loc_FFF13701
  FFF136CC  6183              cmp     #8, r3
  FFF136CE  2135              bne.b   loc_FFF13703  ; XREF OUT: 0xFFF13703:loc_FFF13703
  FFF136D0  FBE2B7D50000      mov.l   #byte_D5B7, r14  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF136D6  58E5              movu.b  [r14], r5
  FFF136D8  6115              cmp     #1, r5
  FFF136DA  2127              bne.b   loc_FFF13701  ; XREF OUT: 0xFFF13701:loc_FFF13701
  FFF136DC  FBE2878D0000      mov.l   #byte_8D87, r14  ; XREF OUT: 0x00008D87:byte_8D87
  FFF136E2  C10E03            mov.b   4+var_1[sp], [r14]
  FFF136E5  F50002            btst    #0, 4+var_2[sp].b
  FFF136E8  FCDB52            scgeu.l r5
  FFF136EB  FBE2888D0000      mov.l   #byte_8D88, r14  ; XREF OUT: 0x00008D88:byte_8D88
  FFF136F1  C3E5              mov.b   r5, [r14]
  FFF136F3  F50102            btst    #1, 4+var_2[sp].b
  FFF136F6  FCDB52            scgeu.l r5
  FFF136F9  FBE2898D0000      mov.l   #byte_8D89, r14  ; XREF OUT: 0x00008D89:byte_8D89
  FFF136FF  C3E5              mov.b   r5, [r14]
loc_FFF13701:
  ; XREF IN: 0xFFF136A1(Code_Near_Jump), 0xFFF136C6(Code_Near_Jump), 0xFFF136CA(Code_Near_Jump), 0xFFF136DA(Code_Near_Jump)
  FFF13701  6616              mov.l   #1, r6
loc_FFF13703:
  ; XREF IN: 0xFFF136CE(Code_Near_Jump)
  FFF13703  FB228E8D0000      mov.l   #byte_8D8E, r2  ; XREF OUT: 0x00008D8E:byte_8D8E
  FFF13709  5825              movu.b  [r2], r5
  FFF1370B  6105              cmp     #0, r5
  FFF1370D  11                beq.s   loc_FFF13716  ; XREF OUT: 0xFFF13716:loc_FFF13716
  FFF1370E  6015              sub     #1, r5
  FFF13710  C325              mov.b   r5, [r2]
  FFF13712  6218              add     #1, r8
  FFF13714  6606              mov.l   #0, r6
loc_FFF13716:
  ; XREF IN: 0xFFF1370D(Code_Near_Jump)
  FFF13716  6018              sub     #1, r8
  FFF13718  5B88              movu.b  r8, r8
  FFF1371A  6108              cmp     #0, r8
  FFF1371C  16                beq.s   loc_FFF13722  ; XREF OUT: 0xFFF13722:loc_FFF13722
  FFF1371D  6106              cmp     #0, r6
  FFF1371F  3A55FF            beq.w   loc_FFF13674  ; XREF OUT: 0xFFF13674:loc_FFF13674
loc_FFF13722:
  ; XREF IN: 0xFFF1371C(Code_Near_Jump)
  FFF13722  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF13728  F54601            btst    #6, 1[r4].b
  FFF1372B  2111              bne.b   loc_FFF1373C  ; XREF OUT: 0xFFF1373C:loc_FFF1373C
  FFF1372D  FB322C040000      mov.l   #byte_42C, r3  ; XREF OUT: 0x0000042C:byte_42C
  FFF13733  B8B5              movu.w  4[r3], r5
  FFF13735  772500FC00        and     #0FC00h, r5
  FFF1373A  90B5              mov.w   r5, 4[r3]
loc_FFF1373C:
  ; XREF IN: 0xFFF1372B(Code_Near_Jump)
  FFF1373C  F54701            btst    #7, 1[r4].b
  FFF1373F  1A                bne.s   loc_FFF13749  ; XREF OUT: 0xFFF13749:loc_FFF13749
  FFF13740  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF13746  3C5900            mov.b   #0, 9[r5]
loc_FFF13749:
  ; XREF IN: 0xFFF1373F(Code_Near_Jump)
  FFF13749  3F6804            rtsd    #10h, r6-r8
