; ============================================================================
; Function: sub_FFF0F487
; Address:  0xFFF0F487 - 0xFFF0F7FF (size=888 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28CCF (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28ED8 (sub_FFF28ED0) [Code_Near_Call]
; Callees (50):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF0F3EF (sub_FFF0F3EF) [Code_Near_Call]
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF05D26 (sub_FFF05D26) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF4DDEF (sub_FFF4DDEF) [Code_Near_Call]
;   -> 0xFFF104E2 (sub_FFF104E2) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF0F811 (sub_FFF0F811) [Code_Near_Call]
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF0FD73 (sub_FFF0FD73) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF0FDA2 (sub_FFF0FDA2) [Code_Near_Call]
;   -> 0xFFF3BD89 (sub_FFF3BD89) [Code_Near_Call]
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF0FCB8 (sub_FFF0FCB8) [Code_Near_Call]
;   -> 0xFFF0FDCF (sub_FFF0FDCF) [Code_Near_Call]
;   -> 0xFFF0FE1D (sub_FFF0FE1D) [Code_Near_Call]
;   -> 0xFFF0FE5C (sub_FFF0FE5C) [Code_Near_Call]
;   -> 0xFFF10333 (sub_FFF10333) [Code_Near_Call]
;   -> 0xFFF0FDFC (sub_FFF0FDFC) [Code_Near_Call]
;   -> 0xFFF0FFB8 (sub_FFF0FFB8) [Code_Near_Call]
;   -> 0xFFF0FC3C (sub_FFF0FC3C) [Code_Near_Call]
;   -> 0xFFF0FF15 (sub_FFF0FF15) [Code_Near_Call]
;   -> 0xFFF0FFC5 (sub_FFF0FFC5) [Code_Near_Call]
;   -> 0xFFF0FFDE (sub_FFF0FFDE) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF10061 (sub_FFF10061) [Code_Near_Call]
;   -> 0xFFF0FBFC (sub_FFF0FBFC) [Code_Near_Call]
;   -> 0xFFF100DD (sub_FFF100DD) [Code_Near_Call]
;   -> 0xFFF1017A (sub_FFF1017A) [Code_Near_Call]
;   -> 0xFFF101CE (sub_FFF101CE) [Code_Near_Call]
;   -> 0xFFF10269 (sub_FFF10269) [Code_Near_Call]
;   -> 0xFFF10309 (sub_FFF10309) [Code_Near_Call]
;   -> 0xFFF103F4 (sub_FFF103F4) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF10487 (sub_FFF10487) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF3A1F7 (sub_FFF3A1F7) [Code_Near_Call]
;   -> 0xFFF0FBD1 (sub_FFF0FBD1) [Code_Near_Call]
;   -> 0xFFF0F85A (sub_FFF0F85A) [Code_Near_Call]
;   -> 0xFFF0F7FF (sub_FFF0F7FF) [Code_Near_Call]
;   -> 0xFFF05D4B (sub_FFF05D4B) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
; ============================================================================

sub_FFF0F487:
  ; XREF IN: 0xFFF28CCF(Code_Near_Call), 0xFFF28ED8(Code_Near_Call)
  FFF0F487  6E67              pushm   r6-r7
  FFF0F489  FB42588D0000      mov.l   #byte_8D58, r4  ; XREF OUT: 0x00008D58:byte_8D58
  FFF0F48F  FB22B9B50000      mov.l   #byte_B5B9, r2  ; XREF OUT: 0x0000B5B9:byte_B5B9
  FFF0F495  F447              btst    #7, [r4].b
  FFF0F497  FCDB52            scgeu.l r5
  FFF0F49A  EF51              mov.l   r5, r1
  FFF0F49C  EF53              mov.l   r5, r3
  FFF0F49E  F422              btst    #2, [r2].b
  FFF0F4A0  FCDB52            scgeu.l r5
  FFF0F4A3  4753              cmp     r5, r3
  FFF0F4A5  201E              beq.b   loc_FFF0F4C3  ; XREF OUT: 0xFFF0F4C3:loc_FFF0F4C3
  FFF0F4A7  7C01              btst    #0, r1
  FFF0F4A9  FCFC43            bmltu   #7, [r4].b
  FFF0F4AC  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF0F4B2  F447              btst    #7, [r4].b
  FFF0F4B4  FCFD5203          bmgeu   #7, 3[r5].b
  FFF0F4B8  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF0F4BE  F054              bset    #4, [r5].b
  FFF0F4C0  3925FF            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0F4C3:
  ; XREF IN: 0xFFF0F4A5(Code_Near_Jump)
  FFF0F4C3  392CFF            bsr.w   sub_FFF0F3EF  ; XREF OUT: 0xFFF0F3EF:sub_FFF0F3EF
  FFF0F4C6  6101              cmp     #0, r1
  FFF0F4C8  3A3403            beq.w   loc_FFF0F7FC  ; XREF OUT: 0xFFF0F7FC:loc_FFF0F7FC
  FFF0F4CB  05701B01          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF0F4CF  6101              cmp     #0, r1
  FFF0F4D1  201F              beq.b   loc_FFF0F4F0  ; XREF OUT: 0xFFF0F4F0:loc_FFF0F4F0
  FFF0F4D3  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0F4D9  F450              btst    #0, [r5].b
  FFF0F4DB  211E              bne.b   loc_FFF0F4F9  ; XREF OUT: 0xFFF0F4F9:loc_FFF0F4F9
  FFF0F4DD  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF0F4E3  F84403            mov.b   #3, [r4]
  FFF0F4E6  754264            mov.l   #64h, r2 ; 'd'
  FFF0F4E9  6651              mov.l   #5, r1
  FFF0F4EB  05F45901          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF0F4EF  0A                bra.s   loc_FFF0F4F9  ; XREF OUT: 0xFFF0F4F9:loc_FFF0F4F9
loc_FFF0F4F0:
  ; XREF IN: 0xFFF0F4D1(Code_Near_Jump)
  FFF0F4F0  FB42608D0000      mov.l   #byte_8D60, r4  ; XREF OUT: 0x00008D60:byte_8D60
  FFF0F4F6  F84401            mov.b   #1, [r4]
loc_FFF0F4F9:
  ; XREF IN: 0xFFF0F4DB(Code_Near_Jump), 0xFFF0F4EF(Code_Near_Jump)
  FFF0F4F9  052D68FF          bsr.a   sub_FFF05D26  ; XREF OUT: 0xFFF05D26:sub_FFF05D26
  FFF0F4FD  6101              cmp     #0, r1
  FFF0F4FF  3B9F02            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F502  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF0F508  F457              btst    #7, [r5].b
  FFF0F50A  3B9402            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F50D  F453              btst    #3, [r5].b
  FFF0F50F  3B8F02            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F512  FB62A8D50000      mov.l   #byte_D5A8, r6  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0F518  F463              btst    #3, [r6].b
  FFF0F51A  3B8402            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F51D  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF0F523  F457              btst    #7, [r5].b
  FFF0F525  3B7902            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F528  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF0F52E  F457              btst    #7, [r5].b
  FFF0F530  3B6E02            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F533  0592EF02          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF0F537  6101              cmp     #0, r1
  FFF0F539  3B6502            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F53C  05B3E803          bsr.a   sub_FFF4DDEF  ; XREF OUT: 0xFFF4DDEF:sub_FFF4DDEF
  FFF0F540  6101              cmp     #0, r1
  FFF0F542  3B5C02            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F545  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF0F54B  5845              movu.b  [r4], r5
  FFF0F54D  6125              cmp     #2, r5
  FFF0F54F  3A4F02            beq.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F552  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF0F558  5845              movu.b  [r4], r5
  FFF0F55A  6115              cmp     #1, r5
  FFF0F55C  19                bne.s   loc_FFF0F565  ; XREF OUT: 0xFFF0F565:loc_FFF0F565
  FFF0F55D  6601              mov.l   #0, r1
  FFF0F55F  39830F            bsr.w   sub_FFF104E2  ; XREF OUT: 0xFFF104E2:sub_FFF104E2
  FFF0F562  383C02            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F565:
  ; XREF IN: 0xFFF0F55C(Code_Near_Jump)
  FFF0F565  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF0F56B  5845              movu.b  [r4], r5
  FFF0F56D  6105              cmp     #0, r5
  FFF0F56F  2019              beq.b   loc_FFF0F588  ; XREF OUT: 0xFFF0F588:loc_FFF0F588
  FFF0F571  6671              mov.l   #7, r1
  FFF0F573  394318            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F576  394318            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0F579  397518            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0F57C  6101              cmp     #0, r1
  FFF0F57E  3A2002            beq.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F581  05054E01          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF0F585  381902            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F588:
  ; XREF IN: 0xFFF0F56F(Code_Near_Jump)
  FFF0F588  F460              btst    #0, [r6].b
  FFF0F58A  17                beq.s   loc_FFF0F591  ; XREF OUT: 0xFFF0F591:loc_FFF0F591
  FFF0F58B  398602            bsr.w   sub_FFF0F811  ; XREF OUT: 0xFFF0F811:sub_FFF0F811
  FFF0F58E  381002            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F591:
  ; XREF IN: 0xFFF0F58A(Code_Near_Jump)
  FFF0F591  05AA1A01          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF0F595  6101              cmp     #0, r1
  FFF0F597  3B0702            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F59A  051A9705          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF0F59E  6101              cmp     #0, r1
  FFF0F5A0  3BF901            bne.w   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
  FFF0F5A3  052A7902          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF0F5A7  6101              cmp     #0, r1
  FFF0F5A9  17                beq.s   loc_FFF0F5B0  ; XREF OUT: 0xFFF0F5B0:loc_FFF0F5B0
  FFF0F5AA  39C907            bsr.w   sub_FFF0FD73  ; XREF OUT: 0xFFF0FD73:sub_FFF0FD73
  FFF0F5AD  38F101            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F5B0:
  ; XREF IN: 0xFFF0F5A9(Code_Near_Jump)
  FFF0F5B0  05101900          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF0F5B4  6101              cmp     #0, r1
  FFF0F5B6  3BE301            bne.w   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
  FFF0F5B9  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF0F5BF  5845              movu.b  [r4], r5
  FFF0F5C1  6105              cmp     #0, r5
  FFF0F5C3  17                beq.s   loc_FFF0F5CA  ; XREF OUT: 0xFFF0F5CA:loc_FFF0F5CA
  FFF0F5C4  39DE07            bsr.w   sub_FFF0FDA2  ; XREF OUT: 0xFFF0FDA2:sub_FFF0FDA2
  FFF0F5C7  38D701            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F5CA:
  ; XREF IN: 0xFFF0F5C3(Code_Near_Jump)
  FFF0F5CA  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F5D0  B97C              movu.w  0Ah[r7], r4
  FFF0F5D2  755424            cmp     #24h, r4 ; '$'
  FFF0F5D5  2A05              bgt.b   loc_FFF0F5DA  ; XREF OUT: 0xFFF0F5DA:loc_FFF0F5DA
  FFF0F5D7  38A000            bra.w   loc_FFF0F677  ; XREF OUT: 0xFFF0F677:loc_FFF0F677
loc_FFF0F5DA:
  ; XREF IN: 0xFFF0F5D5(Code_Near_Jump)
  FFF0F5DA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F5E0  B959              movu.w  0Ah[r5], r1
  FFF0F5E2  05A7C702          bsr.a   sub_FFF3BD89  ; XREF OUT: 0xFFF3BD89:sub_FFF3BD89
  FFF0F5E6  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF0F5EC  EF16              mov.l   r1, r6
  FFF0F5EE  F457              btst    #7, [r5].b
  FFF0F5F0  13                beq.s   loc_FFF0F5F3  ; XREF OUT: 0xFFF0F5F3:loc_FFF0F5F3
  FFF0F5F1  6696              mov.l   #9, r6
loc_FFF0F5F3:
  ; XREF IN: 0xFFF0F5F0(Code_Near_Jump)
  FFF0F5F3  0531BD03          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF0F5F7  6111              cmp     #1, r1
  FFF0F5F9  1E                bne.s   loc_FFF0F5FF  ; XREF OUT: 0xFFF0F5FF:loc_FFF0F5FF
  FFF0F5FA  6166              cmp     #6, r6
  FFF0F5FC  1B                bne.s   loc_FFF0F5FF  ; XREF OUT: 0xFFF0F5FF:loc_FFF0F5FF
  FFF0F5FD  6606              mov.l   #0, r6
loc_FFF0F5FF:
  ; XREF IN: 0xFFF0F5F9(Code_Near_Jump), 0xFFF0F5FC(Code_Near_Jump)
  FFF0F5FF  6631              mov.l   #3, r1
  FFF0F601  057B8604          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF0F605  6101              cmp     #0, r1
  FFF0F607  1A                bne.s   loc_FFF0F611  ; XREF OUT: 0xFFF0F611:loc_FFF0F611
  FFF0F608  6641              mov.l   #4, r1
  FFF0F60A  05728604          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF0F60E  6101              cmp     #0, r1
  FFF0F610  13                beq.s   loc_FFF0F613  ; XREF OUT: 0xFFF0F613:loc_FFF0F613
loc_FFF0F611:
  ; XREF IN: 0xFFF0F607(Code_Near_Jump)
  FFF0F611  6606              mov.l   #0, r6
loc_FFF0F613:
  ; XREF IN: 0xFFF0F610(Code_Near_Jump)
  FFF0F613  7165FF            add     #-1, r6, r5
  FFF0F616  61A5              cmp     #0Ah, r5
  FFF0F618  2505              bleu.b  loc_FFF0F61D  ; XREF OUT: 0xFFF0F61D:loc_FFF0F61D
  FFF0F61A  387F01            bra.w   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
loc_FFF0F61D:
  ; XREF IN: 0xFFF0F618(Code_Near_Jump)
  FFF0F61D  FBE23BFCF9FF      mov.l   #unk_FFF9FC3B, r14  ; XREF OUT: 0xFFF9FC3B:unk_FFF9FC3B
  FFF0F623  FE45EE            mov.b   [r5, r14], r14
  FFF0F626  7F4E              bra.l   r14
  FFF0F628  EF61              mov.l   r6, r1
  FFF0F62A  398E06            bsr.w   sub_FFF0FCB8  ; XREF OUT: 0xFFF0FCB8:sub_FFF0FCB8
  FFF0F62D  387101            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F630  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF0F636  594598            movu.b  98h[r4], r5
  FFF0F639  6125              cmp     #2, r5
  FFF0F63B  11                beq.s   loc_FFF0F644  ; XREF OUT: 0xFFF0F644:loc_FFF0F644
  FFF0F63C  6135              cmp     #3, r5
  FFF0F63E  16                beq.s   loc_FFF0F644  ; XREF OUT: 0xFFF0F644:loc_FFF0F644
  FFF0F63F  6145              cmp     #4, r5
  FFF0F641  3B5801            bne.w   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
loc_FFF0F644:
  ; XREF IN: 0xFFF0F63B(Code_Near_Jump), 0xFFF0F63E(Code_Near_Jump)
  FFF0F644  398B07            bsr.w   sub_FFF0FDCF  ; XREF OUT: 0xFFF0FDCF:sub_FFF0FDCF
  FFF0F647  385701            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F64A  EF61              mov.l   r6, r1
  FFF0F64C  39D107            bsr.w   sub_FFF0FE1D  ; XREF OUT: 0xFFF0FE1D:sub_FFF0FE1D
  FFF0F64F  384F01            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F652  390A08            bsr.w   sub_FFF0FE5C  ; XREF OUT: 0xFFF0FE5C:sub_FFF0FE5C
  FFF0F655  384901            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F658  39DB0C            bsr.w   sub_FFF10333  ; XREF OUT: 0xFFF10333:sub_FFF10333
  FFF0F65B  384301            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F65E  399E07            bsr.w   sub_FFF0FDFC  ; XREF OUT: 0xFFF0FDFC:sub_FFF0FDFC
  FFF0F661  383D01            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F664  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF0F66A  5845              movu.b  [r4], r5
  FFF0F66C  6105              cmp     #0, r5
  FFF0F66E  3A2B01            beq.w   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
  FFF0F671  394709            bsr.w   sub_FFF0FFB8  ; XREF OUT: 0xFFF0FFB8:sub_FFF0FFB8
  FFF0F674  382A01            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F677:
  ; XREF IN: 0xFFF0F5D7(Code_Near_Jump)
  FFF0F677  FB32A8360000      mov.l   #byte_36A8, r3  ; XREF OUT: 0x000036A8:byte_36A8
  FFF0F67D  B135              movu.b  4[r3], r5
  FFF0F67F  7555FF            cmp     #-1, r5
  FFF0F682  17                beq.s   loc_FFF0F689  ; XREF OUT: 0xFFF0F689:loc_FFF0F689
  FFF0F683  39B905            bsr.w   sub_FFF0FC3C  ; XREF OUT: 0xFFF0FC3C:sub_FFF0FC3C
  FFF0F686  381801            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F689:
  ; XREF IN: 0xFFF0F682(Code_Near_Jump)
  FFF0F689  755413            cmp     #13h, r4
  FFF0F68C  1F                bne.s   loc_FFF0F693  ; XREF OUT: 0xFFF0F693:loc_FFF0F693
  FFF0F68D  398808            bsr.w   sub_FFF0FF15  ; XREF OUT: 0xFFF0FF15:sub_FFF0FF15
  FFF0F690  380E01            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F693:
  ; XREF IN: 0xFFF0F68C(Code_Near_Jump)
  FFF0F693  61F4              cmp     #0Fh, r4
  FFF0F695  1F                bne.s   loc_FFF0F69C  ; XREF OUT: 0xFFF0F69C:loc_FFF0F69C
  FFF0F696  392F09            bsr.w   sub_FFF0FFC5  ; XREF OUT: 0xFFF0FFC5:sub_FFF0FFC5
  FFF0F699  380501            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F69C:
  ; XREF IN: 0xFFF0F695(Code_Near_Jump)
  FFF0F69C  75541F            cmp     #1Fh, r4
  FFF0F69F  1F                bne.s   loc_FFF0F6A6  ; XREF OUT: 0xFFF0F6A6:loc_FFF0F6A6
  FFF0F6A0  393E09            bsr.w   sub_FFF0FFDE  ; XREF OUT: 0xFFF0FFDE:sub_FFF0FFDE
  FFF0F6A3  38FB00            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F6A6:
  ; XREF IN: 0xFFF0F69F(Code_Near_Jump)
  FFF0F6A6  61A4              cmp     #0Ah, r4
  FFF0F6A8  210F              bne.b   loc_FFF0F6B7  ; XREF OUT: 0xFFF0F6B7:loc_FFF0F6B7
  FFF0F6AA  052C7702          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF0F6AE  6101              cmp     #0, r1
  FFF0F6B0  1F                bne.s   loc_FFF0F6B7  ; XREF OUT: 0xFFF0F6B7:loc_FFF0F6B7
  FFF0F6B1  39B009            bsr.w   sub_FFF10061  ; XREF OUT: 0xFFF10061:sub_FFF10061
  FFF0F6B4  38EA00            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F6B7:
  ; XREF IN: 0xFFF0F6A8(Code_Near_Jump), 0xFFF0F6B0(Code_Near_Jump)
  FFF0F6B7  B97D              movu.w  0Ah[r7], r5
  FFF0F6B9  61B5              cmp     #0Bh, r5
  FFF0F6BB  2126              bne.b   loc_FFF0F6E1  ; XREF OUT: 0xFFF0F6E1:loc_FFF0F6E1
  FFF0F6BD  FB32CEC20000      mov.l   #byte_C2CE, r3  ; XREF OUT: 0x0000C2CE:byte_C2CE
  FFF0F6C3  5A352301          movu.b  123h[r3], r5
  FFF0F6C7  6105              cmp     #0, r5
  FFF0F6C9  2012              beq.b   loc_FFF0F6DB  ; XREF OUT: 0xFFF0F6DB:loc_FFF0F6DB
  FFF0F6CB  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F6D1  F55232            btst    #2, 32h[r5].b
  FFF0F6D4  17                beq.s   loc_FFF0F6DB  ; XREF OUT: 0xFFF0F6DB:loc_FFF0F6DB
  FFF0F6D5  392705            bsr.w   sub_FFF0FBFC  ; XREF OUT: 0xFFF0FBFC:sub_FFF0FBFC
  FFF0F6D8  38C600            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F6DB:
  ; XREF IN: 0xFFF0F6C9(Code_Near_Jump), 0xFFF0F6D4(Code_Near_Jump)
  FFF0F6DB  39020A            bsr.w   sub_FFF100DD  ; XREF OUT: 0xFFF100DD:sub_FFF100DD
  FFF0F6DE  38C000            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F6E1:
  ; XREF IN: 0xFFF0F6BB(Code_Near_Jump)
  FFF0F6E1  61C5              cmp     #0Ch, r5
  FFF0F6E3  210D              bne.b   loc_FFF0F6F0  ; XREF OUT: 0xFFF0F6F0:loc_FFF0F6F0
  FFF0F6E5  F467              btst    #7, [r6].b
  FFF0F6E7  3BB700            bne.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F6EA  39900A            bsr.w   sub_FFF1017A  ; XREF OUT: 0xFFF1017A:sub_FFF1017A
  FFF0F6ED  38B100            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F6F0:
  ; XREF IN: 0xFFF0F6E3(Code_Near_Jump)
  FFF0F6F0  6155              cmp     #5, r5
  FFF0F6F2  210F              bne.b   loc_FFF0F701  ; XREF OUT: 0xFFF0F701:loc_FFF0F701
  FFF0F6F4  05E27602          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF0F6F8  6101              cmp     #0, r1
  FFF0F6FA  1F                bne.s   loc_FFF0F701  ; XREF OUT: 0xFFF0F701:loc_FFF0F701
  FFF0F6FB  39D30A            bsr.w   sub_FFF101CE  ; XREF OUT: 0xFFF101CE:sub_FFF101CE
  FFF0F6FE  38A000            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F701:
  ; XREF IN: 0xFFF0F6F2(Code_Near_Jump), 0xFFF0F6FA(Code_Near_Jump)
  FFF0F701  B97C              movu.w  0Ah[r7], r4
  FFF0F703  6144              cmp     #4, r4
  FFF0F705  211D              bne.b   loc_FFF0F722  ; XREF OUT: 0xFFF0F722:loc_FFF0F722
  FFF0F707  FB3262340000      mov.l   #byte_3462, r3  ; XREF OUT: 0x00003462:byte_3462
  FFF0F70D  5835              movu.b  [r3], r5
  FFF0F70F  6115              cmp     #1, r5
  FFF0F711  2111              bne.b   loc_FFF0F722  ; XREF OUT: 0xFFF0F722:loc_FFF0F722
  FFF0F713  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF0F719  F456              btst    #6, [r5].b
  FFF0F71B  17                beq.s   loc_FFF0F722  ; XREF OUT: 0xFFF0F722:loc_FFF0F722
  FFF0F71C  394D0B            bsr.w   sub_FFF10269  ; XREF OUT: 0xFFF10269:sub_FFF10269
  FFF0F71F  387F00            bra.w   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F722:
  ; XREF IN: 0xFFF0F705(Code_Near_Jump), 0xFFF0F711(Code_Near_Jump), 0xFFF0F71B(Code_Near_Jump)
  FFF0F722  755424            cmp     #24h, r4 ; '$'
  FFF0F725  1E                bne.s   loc_FFF0F72B  ; XREF OUT: 0xFFF0F72B:loc_FFF0F72B
  FFF0F726  39E30B            bsr.w   sub_FFF10309  ; XREF OUT: 0xFFF10309:sub_FFF10309
  FFF0F729  2E75              bra.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F72B:
  ; XREF IN: 0xFFF0F725(Code_Near_Jump)
  FFF0F72B  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0F731  5A45B105          movu.b  5B1h[r4], r5
  FFF0F735  6105              cmp     #0, r5
  FFF0F737  2011              beq.b   loc_FFF0F748  ; XREF OUT: 0xFFF0F748:loc_FFF0F748
  FFF0F739  6631              mov.l   #3, r1
  FFF0F73B  05418504          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF0F73F  6101              cmp     #0, r1
  FFF0F741  215D              bne.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F743  39B10C            bsr.w   sub_FFF103F4  ; XREF OUT: 0xFFF103F4:sub_FFF103F4
  FFF0F746  2E58              bra.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F748:
  ; XREF IN: 0xFFF0F737(Code_Near_Jump)
  FFF0F748  05623E03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0F74C  6101              cmp     #0, r1
  FFF0F74E  16                beq.s   loc_FFF0F754  ; XREF OUT: 0xFFF0F754:loc_FFF0F754
  FFF0F74F  39380D            bsr.w   sub_FFF10487  ; XREF OUT: 0xFFF10487:sub_FFF10487
  FFF0F752  2E4C              bra.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F754:
  ; XREF IN: 0xFFF0F74E(Code_Near_Jump)
  FFF0F754  05D563FF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF0F758  6101              cmp     #0, r1
  FFF0F75A  2144              bne.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
  FFF0F75C  057A7602          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF0F760  6101              cmp     #0, r1
  FFF0F762  2137              bne.b   loc_FFF0F799  ; XREF OUT: 0xFFF0F799:loc_FFF0F799
  FFF0F764  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F76A  F454              btst    #4, [r5].b
  FFF0F76C  2121              bne.b   loc_FFF0F78D  ; XREF OUT: 0xFFF0F78D:loc_FFF0F78D
  FFF0F76E  FB32CEC20000      mov.l   #byte_C2CE, r3  ; XREF OUT: 0x0000C2CE:byte_C2CE
  FFF0F774  5A342301          movu.b  123h[r3], r4
  FFF0F778  6104              cmp     #0, r4
  FFF0F77A  2013              beq.b   loc_FFF0F78D  ; XREF OUT: 0xFFF0F78D:loc_FFF0F78D
  FFF0F77C  F55732            btst    #7, 32h[r5].b
  FFF0F77F  200E              beq.b   loc_FFF0F78D  ; XREF OUT: 0xFFF0F78D:loc_FFF0F78D
  FFF0F781  0576AA02          bsr.a   sub_FFF3A1F7  ; XREF OUT: 0xFFF3A1F7:sub_FFF3A1F7
  FFF0F785  6101              cmp     #0, r1
  FFF0F787  16                beq.s   loc_FFF0F78D  ; XREF OUT: 0xFFF0F78D:loc_FFF0F78D
  FFF0F788  394904            bsr.w   sub_FFF0FBD1  ; XREF OUT: 0xFFF0FBD1:sub_FFF0FBD1
  FFF0F78B  2E13              bra.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F78D:
  ; XREF IN: 0xFFF0F76C(Code_Near_Jump), 0xFFF0F77A(Code_Near_Jump), 0xFFF0F77F(Code_Near_Jump), 0xFFF0F787(Code_Near_Jump)
  FFF0F78D  FB32CEC20000      mov.l   #byte_C2CE, r3  ; XREF OUT: 0x0000C2CE:byte_C2CE
  FFF0F793  5831              movu.b  [r3], r1
  FFF0F795  39C500            bsr.w   sub_FFF0F85A  ; XREF OUT: 0xFFF0F85A:sub_FFF0F85A
  FFF0F798  0E                bra.s   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F799:
  ; XREF IN: 0xFFF0F5A0(Code_Near_Jump), 0xFFF0F5B6(Code_Near_Jump), 0xFFF0F61A(Code_Near_Jump), 0xFFF0F641(Code_Near_Jump), 0xFFF0F66E(Code_Near_Jump), 0xFFF0F762(Code_Near_Jump)
  FFF0F799  396600            bsr.w   sub_FFF0F7FF  ; XREF OUT: 0xFFF0F7FF:sub_FFF0F7FF
  FFF0F79C  2E02              bra.b   loc_FFF0F79E  ; XREF OUT: 0xFFF0F79E:loc_FFF0F79E
loc_FFF0F79E:
  ; XREF IN: 0xFFF0F4FF(Code_Near_Jump), 0xFFF0F50A(Code_Near_Jump), 0xFFF0F50F(Code_Near_Jump), 0xFFF0F51A(Code_Near_Jump), 0xFFF0F525(Code_Near_Jump), 0xFFF0F530(Code_Near_Jump), 0xFFF0F539(Code_Near_Jump), 0xFFF0F542(Code_Near_Jump), ... (+34)
  FFF0F79E  059D1801          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF0F7A2  6101              cmp     #0, r1
  FFF0F7A4  2158              bne.b   loc_FFF0F7FC  ; XREF OUT: 0xFFF0F7FC:loc_FFF0F7FC
  FFF0F7A6  FB42608D0000      mov.l   #byte_8D60, r4  ; XREF OUT: 0x00008D60:byte_8D60
  FFF0F7AC  5845              movu.b  [r4], r5
  FFF0F7AE  6115              cmp     #1, r5
  FFF0F7B0  2143              bne.b   loc_FFF0F7F3  ; XREF OUT: 0xFFF0F7F3:loc_FFF0F7F3
  FFF0F7B2  059965FF          bsr.a   sub_FFF05D4B  ; XREF OUT: 0xFFF05D4B:sub_FFF05D4B
  FFF0F7B6  6111              cmp     #1, r1
  FFF0F7B8  213B              bne.b   loc_FFF0F7F3  ; XREF OUT: 0xFFF0F7F3:loc_FFF0F7F3
  FFF0F7BA  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0F7C0  FB32342C0000      mov.l   #byte_2C34, r3  ; XREF OUT: 0x00002C34:byte_2C34
  FFF0F7C6  F457              btst    #7, [r5].b
  FFF0F7C8  200E              beq.b   loc_FFF0F7D6  ; XREF OUT: 0xFFF0F7D6:loc_FFF0F7D6
  FFF0F7CA  DC36              mov.w   [r3], r6
  FFF0F7CC  FB42598D0000      mov.l   #byte_8D59, r4  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0F7D2  4846              add     [r4], r6
  FFF0F7D4  2E0C              bra.b   loc_FFF0F7E0  ; XREF OUT: 0xFFF0F7E0:loc_FFF0F7E0
loc_FFF0F7D6:
  ; XREF IN: 0xFFF0F7C8(Code_Near_Jump)
  FFF0F7D6  DC36              mov.w   [r3], r6
  FFF0F7D8  FB42598D0000      mov.l   #byte_8D59, r4  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0F7DE  4046              sub     [r4], r6
loc_FFF0F7E0:
  ; XREF IN: 0xFFF0F7D4(Code_Near_Jump)
  FFF0F7E0  D336              mov.w   r6, [r3]
  FFF0F7E2  DF66              mov.w   r6, r6
  FFF0F7E4  6671              mov.l   #7, r1
  FFF0F7E6  39D015            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F7E9  7E26              abs     r6
  FFF0F7EB  4716              cmp     r1, r6
  FFF0F7ED  290F              blt.b   loc_FFF0F7FC  ; XREF OUT: 0xFFF0F7FC:loc_FFF0F7FC
  FFF0F7EF  058165FF          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
loc_FFF0F7F3:
  ; XREF IN: 0xFFF0F7B0(Code_Near_Jump), 0xFFF0F7B8(Code_Near_Jump)
  FFF0F7F3  FB32342C0000      mov.l   #byte_2C34, r3  ; XREF OUT: 0x00002C34:byte_2C34
  FFF0F7F9  F83500            mov.w   #0, [r3]
loc_FFF0F7FC:
  ; XREF IN: 0xFFF0F4C8(Code_Near_Jump), 0xFFF0F7A4(Code_Near_Jump), 0xFFF0F7ED(Code_Near_Jump)
  FFF0F7FC  3F6702            rtsd    #8, r6-r7
