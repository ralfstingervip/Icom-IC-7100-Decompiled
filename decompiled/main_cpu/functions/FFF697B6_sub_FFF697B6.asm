; ============================================================================
; Function: sub_FFF697B6
; Address:  0xFFF697B6 - 0xFFF699BB (size=517 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2DB (sub_FFF6A2BA) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF65F84 (sub_FFF65F84) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E8DA (sub_FFF5E8DA) [Code_Near_Call]
;   -> 0xFFF5DC0C (sub_FFF5DC0C) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF5DD10 (sub_FFF5DD10) [Code_Near_Call]
;   -> 0xFFF6B9AB (sub_FFF6B9AB) [Code_Near_Call]
;   -> 0xFFF3B13D (sub_FFF3B12E) [Code_Near_Call]
;   -> 0xFFF5DC2F (sub_FFF5DC2F) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F293: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF697B6:
  ; XREF IN: 0xFFF6A2DB(Code_Near_Call)
  FFF697B6  6E67              pushm   r6-r7
  FFF697B8  6040              sub     #4, sp
  FFF697BA  FB72581C0100      mov.l   #byte_11C58, r7  ; XREF OUT: 0x00011C58:byte_11C58
  FFF697C0  C371              mov.b   r1, [r7]
  FFF697C2  5B11              movu.b  r1, r1
  FFF697C4  75512B            cmp     #2Bh, r1 ; '+'
  FFF697C7  2027              beq.b   loc_FFF697EE  ; XREF OUT: 0xFFF697EE:loc_FFF697EE
  FFF697C9  755110            cmp     #10h, r1
  FFF697CC  2044              beq.b   loc_FFF69810  ; XREF OUT: 0xFFF69810:loc_FFF69810
  FFF697CE  75512C            cmp     #2Ch, r1 ; ','
  FFF697D1  205A              beq.b   loc_FFF6982B  ; XREF OUT: 0xFFF6982B:loc_FFF6982B
  FFF697D3  755111            cmp     #11h, r1
  FFF697D6  3ADA00            beq.w   loc_FFF698B0  ; XREF OUT: 0xFFF698B0:loc_FFF698B0
  FFF697D9  75512D            cmp     #2Dh, r1 ; '-'
  FFF697DC  3A5801            beq.w   loc_FFF69934  ; XREF OUT: 0xFFF69934:loc_FFF69934
  FFF697DF  755112            cmp     #12h, r1
  FFF697E2  3A7601            beq.w   loc_FFF69958  ; XREF OUT: 0xFFF69958:loc_FFF69958
  FFF697E5  755113            cmp     #13h, r1
  FFF697E8  3AAF01            beq.w   loc_FFF69997  ; XREF OUT: 0xFFF69997:loc_FFF69997
  FFF697EB  38CB01            bra.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF697EE:
  ; XREF IN: 0xFFF697C7(Code_Near_Jump)
  FFF697EE  0596C7FF          bsr.a   sub_FFF65F84  ; XREF OUT: 0xFFF65F84:sub_FFF65F84
  FFF697F2  6101              cmp     #0, r1
  FFF697F4  3BC201            bne.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF697F7  05D237FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF697FB  6101              cmp     #0, r1
  FFF697FD  3AB901            beq.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF69800  05DA50FF          bsr.a   sub_FFF5E8DA  ; XREF OUT: 0xFFF5E8DA:sub_FFF5E8DA
  FFF69804  6631              mov.l   #3, r1
  FFF69806  050644FF          bsr.a   sub_FFF5DC0C  ; XREF OUT: 0xFFF5DC0C:sub_FFF5DC0C
  FFF6980A  F87410            mov.b   #10h, [r7]
  FFF6980D  38A901            bra.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF69810:
  ; XREF IN: 0xFFF697CC(Code_Near_Jump)
  FFF69810  EF01              mov.l   sp, r1
  FFF69812  056B4AFF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69816  6101              cmp     #0, r1
  FFF69818  3B4A01            bne.w   loc_FFF69962  ; XREF OUT: 0xFFF69962:loc_FFF69962
  FFF6981B  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF69821  F9647401          mov.b   #1, 74h[r6]
  FFF69825  F8742C            mov.b   #2Ch, [r7] ; ','
  FFF69828  388A01            bra.w   loc_FFF699B2  ; XREF OUT: 0xFFF699B2:loc_FFF699B2
loc_FFF6982B:
  ; XREF IN: 0xFFF697D1(Code_Near_Jump)
  FFF6982B  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF69831  5845              movu.b  [r4], r5
  FFF69833  6105              cmp     #0, r5
  FFF69835  19                bne.s   loc_FFF6983E  ; XREF OUT: 0xFFF6983E:loc_FFF6983E
  FFF69836  05F398FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6983A  6161              cmp     #6, r1
  FFF6983C  2121              bne.b   loc_FFF6985D  ; XREF OUT: 0xFFF6985D:loc_FFF6985D
loc_FFF6983E:
  ; XREF IN: 0xFFF69835(Code_Near_Jump)
  FFF6983E  39491B            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF69841  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF69847  5845              movu.b  [r4], r5
  FFF69849  6105              cmp     #0, r5
  FFF6984B  210C              bne.b   loc_FFF69857  ; XREF OUT: 0xFFF69857:loc_FFF69857
  FFF6984D  6121              cmp     #2, r1
  FFF6984F  3A6701            beq.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF69852  6111              cmp     #1, r1
  FFF69854  3A6201            beq.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF69857:
  ; XREF IN: 0xFFF6984B(Code_Near_Jump)
  FFF69857  F87400            mov.b   #0, [r7]
  FFF6985A  385C01            bra.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF6985D:
  ; XREF IN: 0xFFF6983C(Code_Near_Jump)
  FFF6985D  056C37FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69861  6101              cmp     #0, r1
  FFF69863  3A5301            beq.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF69866  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF6986C  6605              mov.l   #0, r5
  FFF6986E  F96939FFFF        mov.w   #-1, 72h[r6]
  FFF69873  7EA5              push.l  r5
  FFF69875  FB52F6220000      mov.l   #byte_22F6, r5  ; XREF OUT: 0x000022F6:byte_22F6
  FFF6987B  7EA5              push.l  r5
  FFF6987D  FB52CC220000      mov.l   #byte_22CC, r5  ; XREF OUT: 0x000022CC:byte_22CC
  FFF69883  7EA5              push.l  r5
  FFF69885  6040              sub     #4, sp
  FFF69887  F8090101          mov.w   #101h, 14h+var_14[sp]
  FFF6988B  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF69891  FB3264250000      mov.l   #byte_2564, r3  ; XREF OUT: 0x00002564:byte_2564
  FFF69897  FB220C210000      mov.l   #byte_210C, r2  ; XREF OUT: 0x0000210C:byte_210C
  FFF6989D  FB1293F2F9FF      mov.l   #aCIc7100Voice, r1; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF698A3  056D44FF          bsr.a   sub_FFF5DD10  ; XREF OUT: 0xFFF5DD10:sub_FFF5DD10
  FFF698A7  710010            add     #10h, sp, sp
  FFF698AA  F87411            mov.b   #11h, [r7]
  FFF698AD  380901            bra.w   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF698B0:
  ; XREF IN: 0xFFF697D6(Code_Near_Jump)
  FFF698B0  EF01              mov.l   sp, r1
  FFF698B2  05CB49FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF698B6  6101              cmp     #0, r1
  FFF698B8  201A              beq.b   loc_FFF698D2  ; XREF OUT: 0xFFF698D2:loc_FFF698D2
  FFF698BA  7501FF            cmp     #-1, r1
  FFF698BD  3BC300            bne.w   loc_FFF69980  ; XREF OUT: 0xFFF69980:loc_FFF69980
  FFF698C0  FBF20C210000      mov.l   #byte_210C, r15  ; XREF OUT: 0x0000210C:byte_210C
  FFF698C6  ECF5              mov.l   [r15], r5
  FFF698C8  F87400            mov.b   #0, [r7]
  FFF698CB  FD744500          max     #0, r5
  FFF698CF  38A200            bra.w   loc_FFF69971  ; XREF OUT: 0xFFF69971:loc_FFF69971
loc_FFF698D2:
  ; XREF IN: 0xFFF698B8(Code_Near_Jump)
  FFF698D2  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF698D8  FBF20C210000      mov.l   #byte_210C, r15  ; XREF OUT: 0x0000210C:byte_210C
  FFF698DE  5D6439            movu.w  72h[r6], r4
  FFF698E1  ECF3              mov.l   [r15], r3
  FFF698E3  4734              cmp     r3, r4
  FFF698E5  2910              blt.b   loc_FFF698F5  ; XREF OUT: 0xFFF698F5:loc_FFF698F5
  FFF698E7  596574            movu.b  74h[r6], r5
  FFF698EA  6105              cmp     #0, r5
  FFF698EC  2016              beq.b   loc_FFF69902  ; XREF OUT: 0xFFF69902:loc_FFF69902
  FFF698EE  6601              mov.l   #0, r1
  FFF698F0  39BB20            bsr.w   sub_FFF6B9AB  ; XREF OUT: 0xFFF6B9AB:sub_FFF6B9AB
  FFF698F3  2E0F              bra.b   loc_FFF69902  ; XREF OUT: 0xFFF69902:loc_FFF69902
loc_FFF698F5:
  ; XREF IN: 0xFFF698E5(Code_Near_Jump)
  FFF698F5  596274            movu.b  74h[r6], r2
  FFF698F8  6102              cmp     #0, r2
  FFF698FA  10                beq.s   loc_FFF69902  ; XREF OUT: 0xFFF69902:loc_FFF69902
  FFF698FB  D364              mov.w   r4, [r6]
  FFF698FD  FDA245            shar    #2, r4, r5
  FFF69900  2E1C              bra.b   loc_FFF6991C  ; XREF OUT: 0xFFF6991C:loc_FFF6991C
loc_FFF69902:
  ; XREF IN: 0xFFF698EC(Code_Near_Jump), 0xFFF698F3(Code_Near_Jump), 0xFFF698FA(Code_Near_Jump)
  FFF69902  FBF20C210000      mov.l   #byte_210C, r15  ; XREF OUT: 0x0000210C:byte_210C
  FFF69908  ECF3              mov.l   [r15], r3
  FFF6990A  6103              cmp     #0, r3
  FFF6990C  2B13              ble.b   loc_FFF6991F  ; XREF OUT: 0xFFF6991F:loc_FFF6991F
  FFF6990E  06C463            cmp     [r6].uw, r3
  FFF69911  2A11              bgt.b   loc_FFF69922  ; XREF OUT: 0xFFF69922:loc_FFF69922
  FFF69913  7135FF            add     #-1, r3, r5
  FFF69916  D365              mov.w   r5, [r6]
  FFF69918  5F55              movu.w  r5, r5
  FFF6991A  6A25              shar    #2, r5
loc_FFF6991C:
  ; XREF IN: 0xFFF69900(Code_Near_Jump)
  FFF6991C  906D              mov.w   r5, 2[r6]
  FFF6991E  0C                bra.s   loc_FFF69922  ; XREF OUT: 0xFFF69922:loc_FFF69922
loc_FFF6991F:
  ; XREF IN: 0xFFF6990C(Code_Near_Jump)
  FFF6991F  F86600            mov.l   #0, [r6]
loc_FFF69922:
  ; XREF IN: 0xFFF69911(Code_Near_Jump), 0xFFF6991E(Code_Near_Jump)
  FFF69922  FB5208180000      mov.l   #byte_1808, r5  ; XREF OUT: 0x00001808:byte_1808
  FFF69928  E353              mov.l   r3, [r5]
  FFF6992A  051318FD          bsr.a   loc_FFF3B13D  ; XREF OUT: 0xFFF3B13D:loc_FFF3B13D
  FFF6992E  F8742D            mov.b   #2Dh, [r7] ; '-'
  FFF69931  388100            bra.w   loc_FFF699B2  ; XREF OUT: 0xFFF699B2:loc_FFF699B2
loc_FFF69934:
  ; XREF IN: 0xFFF697DC(Code_Near_Jump)
  FFF69934  059536FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69938  6101              cmp     #0, r1
  FFF6993A  207C              beq.b   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF6993C  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF69942  B86A              movu.w  2[r6], r2
  FFF69944  FB1293F2F9FF      mov.l   #aCIc7100Voice, r1; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF6994A  6603              mov.l   #0, r3
  FFF6994C  05E342FF          bsr.a   sub_FFF5DC2F  ; XREF OUT: 0xFFF5DC2F:sub_FFF5DC2F
  FFF69950  F16747            bset    #7, 47h[r6].b
  FFF69953  F87412            mov.b   #12h, [r7]
  FFF69956  2E60              bra.b   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF69958:
  ; XREF IN: 0xFFF697E2(Code_Near_Jump)
  FFF69958  EF01              mov.l   sp, r1
  FFF6995A  052349FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6995E  6101              cmp     #0, r1
  FFF69960  2026              beq.b   loc_FFF69986  ; XREF OUT: 0xFFF69986:loc_FFF69986
loc_FFF69962:
  ; XREF IN: 0xFFF69818(Code_Near_Jump)
  FFF69962  7501FF            cmp     #-1, r1
  FFF69965  2151              bne.b   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
  FFF69967  6605              mov.l   #0, r5
  FFF69969  C375              mov.b   r5, [r7]
  FFF6996B  FBF20C210000      mov.l   #byte_210C, r15  ; XREF OUT: 0x0000210C:byte_210C
loc_FFF69971:
  ; XREF IN: 0xFFF698CF(Code_Near_Jump)
  FFF69971  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF69977  E3F5              mov.l   r5, [r15]
  FFF69979  F86600            mov.l   #0, [r6]
  FFF6997C  055F36FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF69980:
  ; XREF IN: 0xFFF698BD(Code_Near_Jump)
  FFF69980  05BD17FD          bsr.a   loc_FFF3B13D  ; XREF OUT: 0xFFF3B13D:loc_FFF3B13D
  FFF69984  2E32              bra.b   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF69986:
  ; XREF IN: 0xFFF69960(Code_Near_Jump)
  FFF69986  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6998C  F054              bset    #4, [r5].b
  FFF6998E  F87400            mov.b   #0, [r7]
  FFF69991  05AC17FD          bsr.a   loc_FFF3B13D  ; XREF OUT: 0xFFF3B13D:loc_FFF3B13D
  FFF69995  2E1D              bra.b   loc_FFF699B2  ; XREF OUT: 0xFFF699B2:loc_FFF699B2
loc_FFF69997:
  ; XREF IN: 0xFFF697E8(Code_Near_Jump)
  FFF69997  EF01              mov.l   sp, r1
  FFF69999  05E448FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6999D  6101              cmp     #0, r1
  FFF6999F  10                beq.s   loc_FFF699A7  ; XREF OUT: 0xFFF699A7:loc_FFF699A7
  FFF699A0  7501FF            cmp     #-1, r1
  FFF699A3  200C              beq.b   loc_FFF699AF  ; XREF OUT: 0xFFF699AF:loc_FFF699AF
  FFF699A5  2E11              bra.b   loc_FFF699B6  ; XREF OUT: 0xFFF699B6:loc_FFF699B6
loc_FFF699A7:
  ; XREF IN: 0xFFF6999F(Code_Near_Jump)
  FFF699A7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF699AD  F054              bset    #4, [r5].b
loc_FFF699AF:
  ; XREF IN: 0xFFF699A3(Code_Near_Jump)
  FFF699AF  F87400            mov.b   #0, [r7]
loc_FFF699B2:
  ; XREF IN: 0xFFF69828(Code_Near_Jump), 0xFFF69931(Code_Near_Jump), 0xFFF69995(Code_Near_Jump)
  FFF699B2  052936FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF699B6:
  ; XREF IN: 0xFFF697EB(Code_Near_Jump), 0xFFF697F4(Code_Near_Jump), 0xFFF697FD(Code_Near_Jump), 0xFFF6980D(Code_Near_Jump), 0xFFF6984F(Code_Near_Jump), 0xFFF69854(Code_Near_Jump), 0xFFF6985A(Code_Near_Jump), 0xFFF69863(Code_Near_Jump), ... (+6)
  FFF699B6  5871              movu.b  [r7], r1
  FFF699B8  3F6703            rtsd    #0Ch, r6-r7
