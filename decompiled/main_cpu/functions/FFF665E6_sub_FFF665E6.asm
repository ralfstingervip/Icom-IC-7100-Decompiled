; ============================================================================
; Function: sub_FFF665E6
; Address:  0xFFF665E6 - 0xFFF667A8 (size=450 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67718 (sub_FFF6760A) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF66A1D (sub_FFF66A1D) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF3942F (sub_FFF3942F) [Code_Near_Call]
;   -> 0xFFF630CD (sub_FFF630CD) [Code_Near_Call]
; ============================================================================

sub_FFF665E6:
  ; XREF IN: 0xFFF67718(Code_Near_Call)
  FFF665E6  6E6A              pushm   r6-r10
  FFF665E8  5B1A              movu.b  r1, r10
  FFF665EA  FB12391C0100      mov.l   #byte_11C39, r1  ; XREF OUT: 0x00011C39:byte_11C39
  FFF665F0  05EA2FFD          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF665F4  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF665FA  5845              movu.b  [r4], r5
  FFF665FC  6105              cmp     #0, r5
  FFF665FE  200F              beq.b   loc_FFF6660D  ; XREF OUT: 0xFFF6660D:loc_FFF6660D
  FFF66600  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF66606  5845              movu.b  [r4], r5
  FFF66608  6105              cmp     #0, r5
  FFF6660A  3A9B01            beq.w   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
loc_FFF6660D:
  ; XREF IN: 0xFFF665FE(Code_Near_Jump)
  FFF6660D  6606              mov.l   #0, r6
  FFF6660F  610A              cmp     #0, r10
  FFF66611  3B0A01            bne.w   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF66614  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF6661A  5845              movu.b  [r4], r5
  FFF6661C  6105              cmp     #0, r5
  FFF6661E  3BFD00            bne.w   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF66621  FB12391C0100      mov.l   #byte_11C39, r1  ; XREF OUT: 0x00011C39:byte_11C39
  FFF66627  5819              movu.b  [r1], r9
  FFF66629  B01D              movu.b  1[r1], r5
  FFF6662B  6D89              shll    #18h, r9
  FFF6662D  6D05              shll    #10h, r5
  FFF6662F  4B59              add     r5, r9
  FFF66631  B095              movu.b  2[r1], r5
  FFF66633  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF66639  6C85              shll    #8, r5
  FFF6663B  4B59              add     r5, r9
  FFF6663D  5845              movu.b  [r4], r5
  FFF6663F  EF68              mov.l   r6, r8
  FFF66641  6105              cmp     #0, r5
  FFF66643  16                beq.s   loc_FFF66649  ; XREF OUT: 0xFFF66649:loc_FFF66649
  FFF66644  39D903            bsr.w   sub_FFF66A1D  ; XREF OUT: 0xFFF66A1D:sub_FFF66A1D
  FFF66647  EF18              mov.l   r1, r8
loc_FFF66649:
  ; XREF IN: 0xFFF66643(Code_Near_Jump)
  FFF66649  6108              cmp     #0, r8
  FFF6664B  202C              beq.b   loc_FFF66677  ; XREF OUT: 0xFFF66677:loc_FFF66677
  FFF6664D  598501            movu.b  1[r8], r5
  FFF66650  6105              cmp     #0, r5
  FFF66652  2125              bne.b   loc_FFF66677  ; XREF OUT: 0xFFF66677:loc_FFF66677
  FFF66654  598103            movu.b  3[r8], r1
  FFF66657  057243FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF6665B  EF16              mov.l   r1, r6
  FFF6665D  598104            movu.b  4[r8], r1
  FFF66660  6D86              shll    #18h, r6
  FFF66662  056743FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF66666  EF17              mov.l   r1, r7
  FFF66668  598105            movu.b  5[r8], r1
  FFF6666B  6D07              shll    #10h, r7
  FFF6666D  055C43FB          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF66671  4B76              add     r7, r6
  FFF66673  6C81              shll    #8, r1
  FFF66675  4B16              add     r1, r6
loc_FFF66677:
  ; XREF IN: 0xFFF6664B(Code_Near_Jump), 0xFFF66652(Code_Near_Jump)
  FFF66677  6108              cmp     #0, r8
  FFF66679  12                beq.s   loc_FFF66683  ; XREF OUT: 0xFFF66683:loc_FFF66683
  FFF6667A  598501            movu.b  1[r8], r5
  FFF6667D  6105              cmp     #0, r5
  FFF6667F  1C                bne.s   loc_FFF66683  ; XREF OUT: 0xFFF66683:loc_FFF66683
  FFF66680  EF65              mov.l   r6, r5
  FFF66682  0B                bra.s   loc_FFF66685  ; XREF OUT: 0xFFF66685:loc_FFF66685
loc_FFF66683:
  ; XREF IN: 0xFFF66679(Code_Near_Jump), 0xFFF6667F(Code_Near_Jump)
  FFF66683  EF95              mov.l   r9, r5
loc_FFF66685:
  ; XREF IN: 0xFFF66682(Code_Near_Jump)
  FFF66685  FB72251A0100      mov.l   #byte_11A25, r7  ; XREF OUT: 0x00011A25:byte_11A25
  FFF6668B  EF56              mov.l   r5, r6
  FFF6668D  5875              movu.b  [r7], r5
  FFF6668F  6105              cmp     #0, r5
  FFF66691  2115              bne.b   loc_FFF666A6  ; XREF OUT: 0xFFF666A6:loc_FFF666A6
  FFF66693  0596CAFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF66697  6101              cmp     #0, r1
  FFF66699  2A0D              bgt.b   loc_FFF666A6  ; XREF OUT: 0xFFF666A6:loc_FFF666A6
  FFF6669B  FB22321C0100      mov.l   #byte_11C32, r2  ; XREF OUT: 0x00011C32:byte_11C32
  FFF666A1  F82400            mov.b   #0, [r2]
  FFF666A4  2E0E              bra.b   loc_FFF666B2  ; XREF OUT: 0xFFF666B2:loc_FFF666B2
loc_FFF666A6:
  ; XREF IN: 0xFFF66691(Code_Near_Jump), 0xFFF66699(Code_Near_Jump)
  FFF666A6  FB22321C0100      mov.l   #byte_11C32, r2  ; XREF OUT: 0x00011C32:byte_11C32
  FFF666AC  5825              movu.b  [r2], r5
  FFF666AE  6105              cmp     #0, r5
  FFF666B0  216B              bne.b   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
loc_FFF666B2:
  ; XREF IN: 0xFFF666A4(Code_Near_Jump)
  FFF666B2  FB42F01A0100      mov.l   #byte_11AF0, r4  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF666B8  5845              movu.b  [r4], r5
  FFF666BA  6105              cmp     #0, r5
  FFF666BC  215F              bne.b   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF666BE  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF666C4  5845              movu.b  [r4], r5
  FFF666C6  6105              cmp     #0, r5
  FFF666C8  2153              bne.b   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF666CA  FB4210180000      mov.l   #byte_1810, r4  ; XREF OUT: 0x00001810:byte_1810
  FFF666D0  EC45              mov.l   [r4], r5
  FFF666D2  7505FF            cmp     #-1, r5
  FFF666D5  2046              beq.b   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF666D7  EF54              mov.l   r5, r4
  FFF666D9  762400FF          and     #-100h, r4
  FFF666DD  4746              cmp     r4, r6
  FFF666DF  2019              beq.b   loc_FFF666F8  ; XREF OUT: 0xFFF666F8:loc_FFF666F8
  FFF666E1  5875              movu.b  [r7], r5
  FFF666E3  6105              cmp     #0, r5
  FFF666E5  2133              bne.b   loc_FFF66718  ; XREF OUT: 0xFFF66718:loc_FFF66718
  FFF666E7  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF666ED  5845              movu.b  [r4], r5
  FFF666EF  6105              cmp     #0, r5
  FFF666F1  2127              bne.b   loc_FFF66718  ; XREF OUT: 0xFFF66718:loc_FFF66718
  FFF666F3  F87401            mov.b   #1, [r7]
  FFF666F6  2E22              bra.b   loc_FFF66718  ; XREF OUT: 0xFFF66718:loc_FFF66718
loc_FFF666F8:
  ; XREF IN: 0xFFF666DF(Code_Near_Jump)
  FFF666F8  5B54              movu.b  r5, r4
  FFF666FA  FB32A7160100      mov.l   #byte_116A7, r3  ; XREF OUT: 0x000116A7:byte_116A7
  FFF66700  4434              cmp     [r3], r4
  FFF66702  2019              beq.b   loc_FFF6671B  ; XREF OUT: 0xFFF6671B:loc_FFF6671B
  FFF66704  5875              movu.b  [r7], r5
  FFF66706  6105              cmp     #0, r5
  FFF66708  2110              bne.b   loc_FFF66718  ; XREF OUT: 0xFFF66718:loc_FFF66718
  FFF6670A  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66710  5845              movu.b  [r4], r5
  FFF66712  6105              cmp     #0, r5
  FFF66714  1C                bne.s   loc_FFF66718  ; XREF OUT: 0xFFF66718:loc_FFF66718
  FFF66715  F87402            mov.b   #2, [r7]
loc_FFF66718:
  ; XREF IN: 0xFFF666E5(Code_Near_Jump), 0xFFF666F1(Code_Near_Jump), 0xFFF666F6(Code_Near_Jump), 0xFFF66708(Code_Near_Jump), 0xFFF66714(Code_Near_Jump)
  FFF66718  F82401            mov.b   #1, [r2]
loc_FFF6671B:
  ; XREF IN: 0xFFF66611(Code_Near_Jump), 0xFFF6661E(Code_Near_Jump), 0xFFF666B0(Code_Near_Jump), 0xFFF666BC(Code_Near_Jump), 0xFFF666C8(Code_Near_Jump), 0xFFF666D5(Code_Near_Jump), 0xFFF66702(Code_Near_Jump)
  FFF6671B  05142DFD          bsr.a   sub_FFF3942F  ; XREF OUT: 0xFFF3942F:sub_FFF3942F
  FFF6671F  6101              cmp     #0, r1
  FFF66721  3A8400            beq.w   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66724  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF6672A  5845              movu.b  [r4], r5
  FFF6672C  6105              cmp     #0, r5
  FFF6672E  200E              beq.b   loc_FFF6673C  ; XREF OUT: 0xFFF6673C:loc_FFF6673C
  FFF66730  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF66736  5845              movu.b  [r4], r5
  FFF66738  6115              cmp     #1, r5
  FFF6673A  206B              beq.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
loc_FFF6673C:
  ; XREF IN: 0xFFF6672E(Code_Near_Jump)
  FFF6673C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF66742  B94D              movu.w  0Ah[r4], r5
  FFF66744  755536            cmp     #36h, r5 ; '6'
  FFF66747  205E              beq.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66749  755534            cmp     #34h, r5 ; '4'
  FFF6674C  2059              beq.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF6674E  755535            cmp     #35h, r5 ; '5'
  FFF66751  2054              beq.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66753  610A              cmp     #0, r10
  FFF66755  2127              bne.b   loc_FFF6677C  ; XREF OUT: 0xFFF6677C:loc_FFF6677C
  FFF66757  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF6675D  5845              movu.b  [r4], r5
  FFF6675F  6105              cmp     #0, r5
  FFF66761  201B              beq.b   loc_FFF6677C  ; XREF OUT: 0xFFF6677C:loc_FFF6677C
  FFF66763  05C6C9FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF66767  6101              cmp     #0, r1
  FFF66769  2A13              bgt.b   loc_FFF6677C  ; XREF OUT: 0xFFF6677C:loc_FFF6677C
  FFF6676B  FB42331C0100      mov.l   #byte_11C33, r4  ; XREF OUT: 0x00011C33:byte_11C33
  FFF66771  5841              movu.b  [r4], r1
  FFF66773  EF62              mov.l   r6, r2
  FFF66775  0558C9FF          bsr.a   sub_FFF630CD  ; XREF OUT: 0xFFF630CD:sub_FFF630CD
  FFF66779  3F6A05            rtsd    #14h, r6-r10
loc_FFF6677C:
  ; XREF IN: 0xFFF66755(Code_Near_Jump), 0xFFF66761(Code_Near_Jump), 0xFFF66769(Code_Near_Jump)
  FFF6677C  610A              cmp     #0, r10
  FFF6677E  2127              bne.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66780  05A9C9FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF66784  6101              cmp     #0, r1
  FFF66786  2A1F              bgt.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66788  FB72251A0100      mov.l   #byte_11A25, r7  ; XREF OUT: 0x00011A25:byte_11A25
  FFF6678E  5871              movu.b  [r7], r1
  FFF66790  6101              cmp     #0, r1
  FFF66792  2013              beq.b   loc_FFF667A5  ; XREF OUT: 0xFFF667A5:loc_FFF667A5
  FFF66794  FB42331C0100      mov.l   #byte_11C33, r4  ; XREF OUT: 0x00011C33:byte_11C33
  FFF6679A  C341              mov.b   r1, [r4]
  FFF6679C  EF62              mov.l   r6, r2
  FFF6679E  052FC9FF          bsr.a   sub_FFF630CD  ; XREF OUT: 0xFFF630CD:sub_FFF630CD
  FFF667A2  F87400            mov.b   #0, [r7]
loc_FFF667A5:
  ; XREF IN: 0xFFF6660A(Code_Near_Jump), 0xFFF66721(Code_Near_Jump), 0xFFF6673A(Code_Near_Jump), 0xFFF66747(Code_Near_Jump), 0xFFF6674C(Code_Near_Jump), 0xFFF66751(Code_Near_Jump), 0xFFF6677E(Code_Near_Jump), 0xFFF66786(Code_Near_Jump), ... (+1)
  FFF667A5  3F6A05            rtsd    #14h, r6-r10
