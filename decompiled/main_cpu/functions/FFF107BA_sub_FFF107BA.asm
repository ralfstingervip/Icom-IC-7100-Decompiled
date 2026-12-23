; ============================================================================
; Function: sub_FFF107BA
; Address:  0xFFF107BA - 0xFFF10B47 (size=909 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28CD5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28CDB (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EDE (sub_FFF28ED0) [Code_Near_Call]
; Callees (32):
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF212A4 (sub_FFF212A4) [Code_Near_Call]
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
;   -> 0xFFF0A067 (sub_FFF0A067) [Code_Near_Call]
;   -> 0xFFF0346F (sub_FFF0346F) [Code_Near_Call]
;   -> 0xFFF0345A (sub_FFF0345A) [Code_Near_Call]
;   -> 0xFFF03660 (sub_FFF03660) [Code_Near_Call]
;   -> 0xFFF03664 (sub_FFF03664) [Code_Near_Call]
;   -> 0xFFF10F04 (sub_FFF10F04) [Code_Near_Call]
;   -> 0xFFF111E5 (sub_FFF111E5) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF05D26 (sub_FFF05D26) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF4DDEF (sub_FFF4DDEF) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3BD55 (sub_FFF3BD55) [Code_Near_Call]
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF434B6 (sub_FFF434B6) [Code_Near_Call]
;   -> 0xFFF434CD (sub_FFF434CD) [Code_Near_Call]
;   -> 0xFFF43542 (sub_FFF43542) [Code_Near_Call]
;   -> 0xFFF43507 (sub_FFF43507) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
;   -> 0xFFF10CEB (sub_FFF10CEB) [Code_Near_Call]
;   -> 0xFFF10D0F (sub_FFF10D0F) [Code_Near_Call]
;   -> 0xFFF261CE (sub_FFF261CE) [Code_Near_Call]
;   -> 0xFFF10C32 (sub_FFF10C32) [Code_Near_Call]
;   -> 0xFFF10B47 (sub_FFF10B47) [Code_Near_Call]
; ============================================================================

sub_FFF107BA:
  ; XREF IN: 0xFFF28CD5(Code_Near_Call), 0xFFF28CDB(Code_Near_Call), 0xFFF28EDE(Code_Near_Call)
  FFF107BA  6E6C              pushm   r6-r12
  FFF107BC  6080              sub     #8, sp
  FFF107BE  5B1C              movu.b  r1, r12
  FFF107C0  754914            mov.l   #14h, r9
  FFF107C3  FB42C2B50000      mov.l   #byte_B5C2, r4  ; XREF OUT: 0x0000B5C2:byte_B5C2
  FFF107C9  610C              cmp     #0, r12
  FFF107CB  210E              bne.b   loc_FFF107D9  ; XREF OUT: 0xFFF107D9:loc_FFF107D9
  FFF107CD  FB32EAB10000      mov.l   #byte_B1EA, r3  ; XREF OUT: 0x0000B1EA:byte_B1EA
  FFF107D3  5837              movu.b  [r3], r7
  FFF107D5  5846              movu.b  [r4], r6
  FFF107D7  2E12              bra.b   loc_FFF107E9  ; XREF OUT: 0xFFF107E9:loc_FFF107E9
loc_FFF107D9:
  ; XREF IN: 0xFFF107CB(Code_Near_Jump)
  FFF107D9  B04E              movu.b  1[r4], r6
  FFF107DB  FB42EAB10000      mov.l   #byte_B1EA, r4  ; XREF OUT: 0x0000B1EA:byte_B1EA
  FFF107E1  B04F              movu.b  1[r4], r7
  FFF107E3  FB32EBB10000      mov.l   #byte_B1EB, r3  ; XREF OUT: 0x0000B1EB:byte_B1EB
loc_FFF107E9:
  ; XREF IN: 0xFFF107D7(Code_Near_Jump)
  FFF107E9  4776              cmp     r7, r6
  FFF107EB  3A2403            beq.w   loc_FFF10B0F  ; XREF OUT: 0xFFF10B0F:loc_FFF10B0F
  FFF107EE  C336              mov.b   r6, [r3]
  FFF107F0  05963B01          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF107F4  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF107FA  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10800  3C5A00            mov.b   #0, 0Ah[r5]
  FFF10803  5DA505            movu.w  0Ah[r10], r5
  FFF10806  FBB2588D0000      mov.l   #byte_8D58, r11  ; XREF OUT: 0x00008D58:byte_8D58
  FFF1080C  6618              mov.l   #1, r8
  FFF1080E  F0B6              bset    #6, [r11].b
  FFF10810  755520            cmp     #20h, r5 ; ' '
  FFF10813  15                beq.s   loc_FFF10818  ; XREF OUT: 0xFFF10818:loc_FFF10818
  FFF10814  755521            cmp     #21h, r5 ; '!'
  FFF10817  1E                bne.s   loc_FFF1081D  ; XREF OUT: 0xFFF1081D:loc_FFF1081D
loc_FFF10818:
  ; XREF IN: 0xFFF10813(Code_Near_Jump)
  FFF10818  754950            mov.l   #50h, r9 ; 'P'
  FFF1081B  2E0F              bra.b   loc_FFF1082A  ; XREF OUT: 0xFFF1082A:loc_FFF1082A
loc_FFF1081D:
  ; XREF IN: 0xFFF10817(Code_Near_Jump)
  FFF1081D  05870A01          bsr.a   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF10821  6121              cmp     #2, r1
  FFF10823  1F                bne.s   loc_FFF1082A  ; XREF OUT: 0xFFF1082A:loc_FFF1082A
  FFF10824  610C              cmp     #0, r12
  FFF10826  1C                bne.s   loc_FFF1082A  ; XREF OUT: 0xFFF1082A:loc_FFF1082A
  FFF10827  754914            mov.l   #14h, r9
loc_FFF1082A:
  ; XREF IN: 0xFFF1081B(Code_Near_Jump), 0xFFF10823(Code_Near_Jump), 0xFFF10826(Code_Near_Jump)
  FFF1082A  F4B5              btst    #5, [r11].b
  FFF1082C  202F              beq.b   loc_FFF1085B  ; XREF OUT: 0xFFF1085B:loc_FFF1085B
  FFF1082E  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF10834  FB325F8D0000      mov.l   #byte_8D5F, r3  ; XREF OUT: 0x00008D5F:byte_8D5F
  FFF1083A  B1CD              movu.b  7[r4], r5
  FFF1083C  5834              movu.b  [r3], r4
  FFF1083E  4B54              add     r5, r4
  FFF10840  FD748402          div     #2, r4
  FFF10844  5B45              movu.b  r4, r5
  FFF10846  C334              mov.b   r4, [r3]
  FFF10848  6105              cmp     #0, r5
  FFF1084A  1B                bne.s   loc_FFF1084D  ; XREF OUT: 0xFFF1084D:loc_FFF1084D
  FFF1084B  6614              mov.l   #1, r4
loc_FFF1084D:
  ; XREF IN: 0xFFF1084A(Code_Near_Jump)
  FFF1084D  5B44              movu.b  r4, r4
  FFF1084F  EF95              mov.l   r9, r5
  FFF10851  FC2745            divu    r4, r5
  FFF10854  5B58              movu.b  r5, r8
  FFF10856  6108              cmp     #0, r8
  FFF10858  1B                bne.s   loc_FFF1085B  ; XREF OUT: 0xFFF1085B:loc_FFF1085B
  FFF10859  6618              mov.l   #1, r8
loc_FFF1085B:
  ; XREF IN: 0xFFF1082C(Code_Near_Jump), 0xFFF10858(Code_Near_Jump)
  FFF1085B  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF10861  4376              sub     r7, r6
  FFF10863  3C5700            mov.b   #0, 7[r5]
  FFF10866  CF65              mov.b   r6, r5
  FFF10868  F0B5              bset    #5, [r11].b
  FFF1086A  6105              cmp     #0, r5
  FFF1086C  290C              blt.b   loc_FFF10878  ; XREF OUT: 0xFFF10878:loc_FFF10878
  FFF1086E  FB725D8D0000      mov.l   #byte_8D5D, r7  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10874  F077              bset    #7, [r7].b
  FFF10876  2E0E              bra.b   loc_FFF10884  ; XREF OUT: 0xFFF10884:loc_FFF10884
loc_FFF10878:
  ; XREF IN: 0xFFF1086C(Code_Near_Jump)
  FFF10878  5B66              movu.b  r6, r6
  FFF1087A  FB725D8D0000      mov.l   #byte_8D5D, r7  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10880  7E16              neg     r6
  FFF10882  F07F              bclr    #7, [r7].b
loc_FFF10884:
  ; XREF IN: 0xFFF10876(Code_Near_Jump)
  FFF10884  EF65              mov.l   r6, r5
  FFF10886  FB62598D0000      mov.l   #byte_8D59, r6  ; XREF OUT: 0x00008D59:byte_8D59
  FFF1088C  C365              mov.b   r5, [r6]
  FFF1088E  05AD0701          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF10892  6101              cmp     #0, r1
  FFF10894  201F              beq.b   loc_FFF108B3  ; XREF OUT: 0xFFF108B3:loc_FFF108B3
  FFF10896  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1089C  F450              btst    #0, [r5].b
  FFF1089E  2119              bne.b   loc_FFF108B7  ; XREF OUT: 0xFFF108B7:loc_FFF108B7
  FFF108A0  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF108A6  F84403            mov.b   #3, [r4]
  FFF108A9  754264            mov.l   #64h, r2 ; 'd'
  FFF108AC  6651              mov.l   #5, r1
  FFF108AE  05314601          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF108B2  0D                bra.s   loc_FFF108B7  ; XREF OUT: 0xFFF108B7:loc_FFF108B7
loc_FFF108B3:
  ; XREF IN: 0xFFF10894(Code_Near_Jump)
  FFF108B3  05BD54FF          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
loc_FFF108B7:
  ; XREF IN: 0xFFF1089E(Code_Near_Jump), 0xFFF108B2(Code_Near_Jump)
  FFF108B7  05B097FF          bsr.a   sub_FFF0A067  ; XREF OUT: 0xFFF0A067:sub_FFF0A067
  FFF108BB  6101              cmp     #0, r1
  FFF108BD  3B6D02            bne.w   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF108C0  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF108C6  5845              movu.b  [r4], r5
  FFF108C8  6115              cmp     #1, r5
  FFF108CA  212E              bne.b   loc_FFF108F8  ; XREF OUT: 0xFFF108F8:loc_FFF108F8
  FFF108CC  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF108D2  5845              movu.b  [r4], r5
  FFF108D4  6105              cmp     #0, r5
  FFF108D6  3A5402            beq.w   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF108D9  05962BFF          bsr.a   sub_FFF0346F  ; XREF OUT: 0xFFF0346F:sub_FFF0346F
  FFF108DD  6101              cmp     #0, r1
  FFF108DF  1A                bne.s   loc_FFF108E9  ; XREF OUT: 0xFFF108E9:loc_FFF108E9
  FFF108E0  057A2BFF          bsr.a   sub_FFF0345A  ; XREF OUT: 0xFFF0345A:sub_FFF0345A
  FFF108E4  6101              cmp     #0, r1
  FFF108E6  3B4402            bne.w   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF108E9:
  ; XREF IN: 0xFFF108DF(Code_Near_Jump)
  FFF108E9  F477              btst    #7, [r7].b
  FFF108EB  17                beq.s   loc_FFF108F2  ; XREF OUT: 0xFFF108F2:loc_FFF108F2
  FFF108EC  05742DFF          bsr.a   sub_FFF03660  ; XREF OUT: 0xFFF03660:sub_FFF03660
  FFF108F0  2E16              bra.b   loc_FFF10906  ; XREF OUT: 0xFFF10906:loc_FFF10906
loc_FFF108F2:
  ; XREF IN: 0xFFF108EB(Code_Near_Jump)
  FFF108F2  05722DFF          bsr.a   sub_FFF03664  ; XREF OUT: 0xFFF03664:sub_FFF03664
  FFF108F6  2E10              bra.b   loc_FFF10906  ; XREF OUT: 0xFFF10906:loc_FFF10906
loc_FFF108F8:
  ; XREF IN: 0xFFF108CA(Code_Near_Jump)
  FFF108F8  050C0600          bsr.a   sub_FFF10F04  ; XREF OUT: 0xFFF10F04:sub_FFF10F04
  FFF108FC  6101              cmp     #0, r1
  FFF108FE  200F              beq.b   loc_FFF1090D  ; XREF OUT: 0xFFF1090D:loc_FFF1090D
  FFF10900  05E50800          bsr.a   sub_FFF111E5  ; XREF OUT: 0xFFF111E5:sub_FFF111E5
  FFF10904  6641              mov.l   #4, r1
loc_FFF10906:
  ; XREF IN: 0xFFF108F0(Code_Near_Jump), 0xFFF108F6(Code_Near_Jump)
  FFF10906  05CA52FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF1090A  382002            bra.w   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF1090D:
  ; XREF IN: 0xFFF108FE(Code_Near_Jump)
  FFF1090D  052E0701          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF10911  6101              cmp     #0, r1
  FFF10913  3B1702            bne.w   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF10916  051054FF          bsr.a   sub_FFF05D26  ; XREF OUT: 0xFFF05D26:sub_FFF05D26
  FFF1091A  6101              cmp     #0, r1
  FFF1091C  3BF101            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1091F  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF10925  F457              btst    #7, [r5].b
  FFF10927  3BE601            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1092A  F453              btst    #3, [r5].b
  FFF1092C  3BE101            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1092F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF10935  F453              btst    #3, [r5].b
  FFF10937  3BD601            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1093A  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF10940  F5570B            btst    #7, 0Bh[r5].b
  FFF10943  3BCA01            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10946  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF1094C  F457              btst    #7, [r5].b
  FFF1094E  3BBF01            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10951  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF10957  F457              btst    #7, [r5].b
  FFF10959  3BB401            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1095C  0569DB02          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF10960  6101              cmp     #0, r1
  FFF10962  3BAB01            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10965  058AD403          bsr.a   sub_FFF4DDEF  ; XREF OUT: 0xFFF4DDEF:sub_FFF4DDEF
  FFF10969  6101              cmp     #0, r1
  FFF1096B  3BA201            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF1096E  05686402          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF10972  6101              cmp     #0, r1
  FFF10974  3B9901            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10977  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1097D  5845              movu.b  [r4], r5
  FFF1097F  6125              cmp     #2, r5
  FFF10981  3A8C01            beq.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10984  5DA105            movu.w  0Ah[r10], r1
  FFF10987  05CEB302          bsr.a   sub_FFF3BD55  ; XREF OUT: 0xFFF3BD55:sub_FFF3BD55
  FFF1098B  6101              cmp     #0, r1
  FFF1098D  3B8001            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10990  053D6502          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF10994  6101              cmp     #0, r1
  FFF10996  3B7701            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF10999  05270500          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF1099D  6101              cmp     #0, r1
  FFF1099F  3B6E01            bne.w   loc_FFF10B0D  ; XREF OUT: 0xFFF10B0D:loc_FFF10B0D
  FFF109A2  610C              cmp     #0, r12
  FFF109A4  1D                bne.s   loc_FFF109A9  ; XREF OUT: 0xFFF109A9:loc_FFF109A9
  FFF109A5  05C32D03          bsr.a   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
loc_FFF109A9:
  ; XREF IN: 0xFFF109A4(Code_Near_Jump)
  FFF109A9  5DA505            movu.w  0Ah[r10], r5
  FFF109AC  755520            cmp     #20h, r5 ; ' '
  FFF109AF  3B8400            bne.w   loc_FFF10A33  ; XREF OUT: 0xFFF10A33:loc_FFF10A33
  FFF109B2  5864              movu.b  [r6], r4
  FFF109B4  F477              btst    #7, [r7].b
  FFF109B6  FCDB32            scgeu.l r3
  FFF109B9  FF3548            mul     r4, r8, r5
  FFF109BC  5F55              movu.w  r5, r5
  FFF109BE  FD745564          min     #64h, r5 ; 'd'
  FFF109C2  5B54              movu.b  r5, r4
  FFF109C4  C364              mov.b   r4, [r6]
  FFF109C6  610C              cmp     #0, r12
  FFF109C8  2134              bne.b   loc_FFF109FC  ; XREF OUT: 0xFFF109FC:loc_FFF109FC
  FFF109CA  59A502            movu.b  2[r10], r5
  FFF109CD  751564            mul     #64h, r5 ; 'd'
  FFF109D0  FD7885FF00        div     #0FFh, r5
  FFF109D5  C305              mov.b   r5, 8+var_8[sp]
  FFF109D7  6040              sub     #4, sp
  FFF109D9  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF109DB  710104            add     #0Ch+var_8, sp, r1
  FFF109DE  754364            mov.l   #64h, r3 ; 'd'
  FFF109E1  6602              mov.l   #0, r2
  FFF109E3  39A8F4            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF109E6  6240              add     #4, sp
  FFF109E8  5801              movu.b  8+var_8[sp], r1
  FFF109EA  FB525F84F9FF      mov.l   #(asc_FFF9845B+4), r5; ""  ; XREF OUT: 0xFFF9845F
  FFF109F0  FEC151            movu.b  [r1, r5], r1
  FFF109F3  C301              mov.b   r1, 8+var_8[sp]
  FFF109F5  05C12A03          bsr.a   sub_FFF434B6  ; XREF OUT: 0xFFF434B6:sub_FFF434B6
  FFF109F9  38BA00            bra.w   loc_FFF10AB3  ; XREF OUT: 0xFFF10AB3:loc_FFF10AB3
loc_FFF109FC:
  ; XREF IN: 0xFFF109C8(Code_Near_Jump)
  FFF109FC  FB52BCD50000      mov.l   #byte_D5BC, r5  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF10A02  5855              movu.b  [r5], r5
  FFF10A04  751564            mul     #64h, r5 ; 'd'
  FFF10A07  FD7885FF00        div     #0FFh, r5
  FFF10A0C  C305              mov.b   r5, 8+var_8[sp]
  FFF10A0E  6040              sub     #4, sp
  FFF10A10  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF10A12  710104            add     #0Ch+var_8, sp, r1
  FFF10A15  754364            mov.l   #64h, r3 ; 'd'
  FFF10A18  6602              mov.l   #0, r2
  FFF10A1A  3971F4            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF10A1D  6240              add     #4, sp
  FFF10A1F  5801              movu.b  8+var_8[sp], r1
  FFF10A21  FB525F84F9FF      mov.l   #(asc_FFF9845B+4), r5; ""  ; XREF OUT: 0xFFF9845F
  FFF10A27  FEC151            movu.b  [r1, r5], r1
  FFF10A2A  C301              mov.b   r1, 8+var_8[sp]
  FFF10A2C  05A12A03          bsr.a   sub_FFF434CD  ; XREF OUT: 0xFFF434CD:sub_FFF434CD
  FFF10A30  388300            bra.w   loc_FFF10AB3  ; XREF OUT: 0xFFF10AB3:loc_FFF10AB3
loc_FFF10A33:
  ; XREF IN: 0xFFF109AF(Code_Near_Jump)
  FFF10A33  755521            cmp     #21h, r5 ; '!'
  FFF10A36  3B8B00            bne.w   loc_FFF10AC1  ; XREF OUT: 0xFFF10AC1:loc_FFF10AC1
  FFF10A39  5864              movu.b  [r6], r4
  FFF10A3B  F477              btst    #7, [r7].b
  FFF10A3D  FCDB32            scgeu.l r3
  FFF10A40  FF3548            mul     r4, r8, r5
  FFF10A43  5F55              movu.w  r5, r5
  FFF10A45  FD745564          min     #64h, r5 ; 'd'
  FFF10A49  5B54              movu.b  r5, r4
  FFF10A4B  C364              mov.b   r4, [r6]
  FFF10A4D  610C              cmp     #0, r12
  FFF10A4F  2134              bne.b   loc_FFF10A83  ; XREF OUT: 0xFFF10A83:loc_FFF10A83
  FFF10A51  59A203            movu.b  3[r10], r2
  FFF10A54  FB52C484F9FF      mov.l   #unk_FFF984C4, r5  ; XREF OUT: 0xFFF984C4:unk_FFF984C4
  FFF10A5A  FEC251            movu.b  [r2, r5], r1
  FFF10A5D  8101              mov.b   r1, 8+var_4[sp]
  FFF10A5F  6040              sub     #4, sp
  FFF10A61  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF10A63  710108            add     #0Ch+var_4, sp, r1
  FFF10A66  754326            mov.l   #26h, r3 ; '&'
  FFF10A69  6602              mov.l   #0, r2
  FFF10A6B  3920F4            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF10A6E  6240              add     #4, sp
  FFF10A70  B101              movu.b  8+var_4[sp], r1
  FFF10A72  FB52C485F9FF      mov.l   #(asc_FFF98584+40h), r5; ""  ; XREF OUT: 0xFFF985C4
  FFF10A78  FEC151            movu.b  [r1, r5], r1
  FFF10A7B  8101              mov.b   r1, 8+var_4[sp]
  FFF10A7D  05C52A03          bsr.a   sub_FFF43542  ; XREF OUT: 0xFFF43542:sub_FFF43542
  FFF10A81  2E32              bra.b   loc_FFF10AB3  ; XREF OUT: 0xFFF10AB3:loc_FFF10AB3
loc_FFF10A83:
  ; XREF IN: 0xFFF10A4F(Code_Near_Jump)
  FFF10A83  5DA202            movu.w  4[r10], r2
  FFF10A86  7225D4FE          add     #-12Ch, r2, r5
  FFF10A8A  FD748505          div     #5, r5
  FFF10A8E  8105              mov.b   r5, 8+var_4[sp]
  FFF10A90  6040              sub     #4, sp
  FFF10A92  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF10A94  710108            add     #0Ch+var_4, sp, r1
  FFF10A97  754378            mov.l   #78h, r3 ; 'x'
  FFF10A9A  6602              mov.l   #0, r2
  FFF10A9C  39EFF3            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF10A9F  6240              add     #4, sp
  FFF10AA1  B105              movu.b  8+var_4[sp], r5
  FFF10AA3  6C85              shll    #8, r5
  FFF10AA5  72518000          add     #80h, r5, r1
  FFF10AA9  FD749179          divu    #79h, r1 ; 'y'
  FFF10AAD  5B11              movu.b  r1, r1
  FFF10AAF  05582A03          bsr.a   sub_FFF43507  ; XREF OUT: 0xFFF43507:sub_FFF43507
loc_FFF10AB3:
  ; XREF IN: 0xFFF109F9(Code_Near_Jump), 0xFFF10A30(Code_Near_Jump), 0xFFF10A81(Code_Near_Jump)
  FFF10AB3  05880F00          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10AB7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10ABD  F054              bset    #4, [r5].b
  FFF10ABF  2E6B              bra.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10AC1:
  ; XREF IN: 0xFFF10A36(Code_Near_Jump)
  FFF10AC1  05E30701          bsr.a   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF10AC5  6101              cmp     #0, r1
  FFF10AC7  2122              bne.b   loc_FFF10AE9  ; XREF OUT: 0xFFF10AE9:loc_FFF10AE9
  FFF10AC9  610C              cmp     #0, r12
  FFF10ACB  1D                bne.s   loc_FFF10AD0  ; XREF OUT: 0xFFF10AD0:loc_FFF10AD0
  FFF10ACC  391F02            bsr.w   sub_FFF10CEB  ; XREF OUT: 0xFFF10CEB:sub_FFF10CEB
  FFF10ACF  0C                bra.s   loc_FFF10AD3  ; XREF OUT: 0xFFF10AD3:loc_FFF10AD3
loc_FFF10AD0:
  ; XREF IN: 0xFFF10ACB(Code_Near_Jump)
  FFF10AD0  393F02            bsr.w   sub_FFF10D0F  ; XREF OUT: 0xFFF10D0F:sub_FFF10D0F
loc_FFF10AD3:
  ; XREF IN: 0xFFF10ACF(Code_Near_Jump)
  FFF10AD3  05FB5601          bsr.a   sub_FFF261CE  ; XREF OUT: 0xFFF261CE:sub_FFF261CE
  FFF10AD7  5DA505            movu.w  0Ah[r10], r5
  FFF10ADA  755516            cmp     #16h, r5
  FFF10ADD  16                beq.s   loc_FFF10AE3  ; XREF OUT: 0xFFF10AE3:loc_FFF10AE3
  FFF10ADE  755524            cmp     #24h, r5 ; '$'
  FFF10AE1  2149              bne.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10AE3:
  ; XREF IN: 0xFFF10ADD(Code_Near_Jump)
  FFF10AE3  05580F00          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10AE7  2E43              bra.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10AE9:
  ; XREF IN: 0xFFF10AC7(Code_Near_Jump)
  FFF10AE9  05BB0701          bsr.a   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF10AED  6111              cmp     #1, r1
  FFF10AEF  18                bne.s   loc_FFF10AF7  ; XREF OUT: 0xFFF10AF7:loc_FFF10AF7
  FFF10AF0  EFC1              mov.l   r12, r1
  FFF10AF2  394001            bsr.w   sub_FFF10C32  ; XREF OUT: 0xFFF10C32:sub_FFF10C32
  FFF10AF5  2E35              bra.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10AF7:
  ; XREF IN: 0xFFF10AEF(Code_Near_Jump)
  FFF10AF7  610C              cmp     #0, r12
  FFF10AF9  2131              bne.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF10AFB  5864              movu.b  [r6], r4
  FFF10AFD  FF3548            mul     r4, r8, r5
  FFF10B00  5F55              movu.w  r5, r5
  FFF10B02  FD745564          min     #64h, r5 ; 'd'
  FFF10B06  C365              mov.b   r5, [r6]
  FFF10B08  393F00            bsr.w   sub_FFF10B47  ; XREF OUT: 0xFFF10B47:sub_FFF10B47
  FFF10B0B  2E1F              bra.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10B0D:
  ; XREF IN: 0xFFF1091C(Code_Near_Jump), 0xFFF10927(Code_Near_Jump), 0xFFF1092C(Code_Near_Jump), 0xFFF10937(Code_Near_Jump), 0xFFF10943(Code_Near_Jump), 0xFFF1094E(Code_Near_Jump), 0xFFF10959(Code_Near_Jump), 0xFFF10962(Code_Near_Jump), ... (+6)
  FFF10B0D  2E1D              bra.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
loc_FFF10B0F:
  ; XREF IN: 0xFFF107EB(Code_Near_Jump)
  FFF10B0F  FB52588D0000      mov.l   #byte_8D58, r5  ; XREF OUT: 0x00008D58:byte_8D58
  FFF10B15  EF5B              mov.l   r5, r11
  FFF10B17  F456              btst    #6, [r5].b
  FFF10B19  2011              beq.b   loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF10B1B  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF10B21  B2C5              movu.b  0Ah[r4], r5
  FFF10B23  755532            cmp     #32h, r5 ; '2'
  FFF10B26  2304              bltu.b  loc_FFF10B2A  ; XREF OUT: 0xFFF10B2A:loc_FFF10B2A
  FFF10B28  F0BE              bclr    #6, [r11].b
loc_FFF10B2A:
  ; XREF IN: 0xFFF108BD(Code_Near_Jump), 0xFFF108D6(Code_Near_Jump), 0xFFF108E6(Code_Near_Jump), 0xFFF1090A(Code_Near_Jump), 0xFFF10913(Code_Near_Jump), 0xFFF10ABF(Code_Near_Jump), 0xFFF10AE1(Code_Near_Jump), 0xFFF10AE7(Code_Near_Jump), ... (+6)
  FFF10B2A  F4B5              btst    #5, [r11].b
  FFF10B2C  2018              beq.b   loc_FFF10B44  ; XREF OUT: 0xFFF10B44:loc_FFF10B44
  FFF10B2E  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF10B34  B1DC              movu.b  7[r5], r4
  FFF10B36  4794              cmp     r9, r4
  FFF10B38  230C              bltu.b  loc_FFF10B44  ; XREF OUT: 0xFFF10B44:loc_FFF10B44
  FFF10B3A  FB325F8D0000      mov.l   #byte_8D5F, r3  ; XREF OUT: 0x00008D5F:byte_8D5F
  FFF10B40  C339              mov.b   r9, [r3]
  FFF10B42  F0BD              bclr    #5, [r11].b
loc_FFF10B44:
  ; XREF IN: 0xFFF10B2C(Code_Near_Jump), 0xFFF10B38(Code_Near_Jump)
  FFF10B44  3F6C09            rtsd    #24h, r6-r12
