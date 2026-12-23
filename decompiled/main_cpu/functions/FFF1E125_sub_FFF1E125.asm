; ============================================================================
; Function: sub_FFF1E125
; Address:  0xFFF1E125 - 0xFFF1EBB1 (size=2700 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DF1D (sub_FFF1DECF) [Code_Near_Call]
; Callees (43):
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF0A053 (sub_FFF0A053) [Code_Near_Call]
;   -> 0xFFF0A067 (sub_FFF0A067) [Code_Near_Call]
;   -> 0xFFF3D9DE (sub_FFF3D9DE) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1DA7C (sub_FFF1DA7C) [Code_Near_Call]
;   -> 0xFFF1D84D (sub_FFF1D825) [Code_Near_Call]
;   -> 0xFFF0346F (sub_FFF0346F) [Code_Near_Call]
;   -> 0xFFF0345A (sub_FFF0345A) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF10F04 (sub_FFF10F04) [Code_Near_Call]
;   -> 0xFFF10F2B (sub_FFF10F2B) [Code_Near_Call]
;   -> 0xFFF3BE02 (sub_FFF3BE02) [Code_Near_Call]
;   -> 0xFFF51322 (sub_FFF51322) [Code_Near_Call]
;   -> 0xFFF53CF9 (sub_FFF53CF9) [Code_Near_Call]
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF4B45C (sub_FFF4B45C) [Code_Near_Call]
;   -> 0xFFF5592B (sub_FFF5592B) [Code_Near_Call]
;   -> 0xFFF2D924 (sub_FFF2D924) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF68830 (sub_FFF68830) [Code_Near_Call]
;   -> 0xFFF6BEAA (sub_FFF6BEAA) [Code_Near_Call]
;   -> 0xFFF6BECB (sub_FFF6BECB) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3BD44 (sub_FFF3BD44) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF68CB4 (sub_FFF68CB4) [Code_Near_Call]
;   -> 0xFFF6B192 (sub_FFF6B192) [Code_Near_Call]
;   -> 0xFFF3BDDB (sub_FFF3BDDB) [Code_Near_Call]
;   -> 0xFFF4DDEF (sub_FFF4DDEF) [Code_Near_Call]
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF1D874 (sub_FFF1D874) [Code_Near_Call]
;   -> 0xFFF1D825 (sub_FFF1D825) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF1E125:
  ; XREF IN: 0xFFF1DF1D(Code_Near_Call)
  FFF1E125  6E6A              pushm   r6-r10
  FFF1E127  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1E12D  5845              movu.b  [r4], r5
  FFF1E12F  EF57              mov.l   r5, r7
  FFF1E131  715600            add     #0, r5, r6
  FFF1E134  2019              beq.b   loc_FFF1E14D  ; XREF OUT: 0xFFF1E14D:loc_FFF1E14D
  FFF1E136  755632            cmp     #32h, r6 ; '2'
  FFF1E139  2907              blt.b   loc_FFF1E140  ; XREF OUT: 0xFFF1E140:loc_FFF1E140
  FFF1E13B  755635            cmp     #35h, r6 ; '5'
  FFF1E13E  2B0F              ble.b   loc_FFF1E14D  ; XREF OUT: 0xFFF1E14D:loc_FFF1E14D
loc_FFF1E140:
  ; XREF IN: 0xFFF1E139(Code_Near_Jump)
  FFF1E140  755638            cmp     #38h, r6 ; '8'
  FFF1E143  2907              blt.b   loc_FFF1E14A  ; XREF OUT: 0xFFF1E14A:loc_FFF1E14A
  FFF1E145  75563B            cmp     #3Bh, r6 ; ';'
  FFF1E148  2B05              ble.b   loc_FFF1E14D  ; XREF OUT: 0xFFF1E14D:loc_FFF1E14D
loc_FFF1E14A:
  ; XREF IN: 0xFFF1E143(Code_Near_Jump)
  FFF1E14A  393C62            bsr.w   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
loc_FFF1E14D:
  ; XREF IN: 0xFFF1E134(Code_Near_Jump), 0xFFF1E13E(Code_Near_Jump), 0xFFF1E148(Code_Near_Jump)
  FFF1E14D  6608              mov.l   #0, r8
  FFF1E14F  6106              cmp     #0, r6
  FFF1E151  204F              beq.b   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
  FFF1E153  755632            cmp     #32h, r6 ; '2'
  FFF1E156  2907              blt.b   loc_FFF1E15D  ; XREF OUT: 0xFFF1E15D:loc_FFF1E15D
  FFF1E158  755635            cmp     #35h, r6 ; '5'
  FFF1E15B  2B45              ble.b   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
loc_FFF1E15D:
  ; XREF IN: 0xFFF1E156(Code_Near_Jump)
  FFF1E15D  755638            cmp     #38h, r6 ; '8'
  FFF1E160  2907              blt.b   loc_FFF1E167  ; XREF OUT: 0xFFF1E167:loc_FFF1E167
  FFF1E162  75563B            cmp     #3Bh, r6 ; ';'
  FFF1E165  2B3B              ble.b   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
loc_FFF1E167:
  ; XREF IN: 0xFFF1E160(Code_Near_Jump)
  FFF1E167  6116              cmp     #1, r6
  FFF1E169  2021              beq.b   loc_FFF1E18A  ; XREF OUT: 0xFFF1E18A:loc_FFF1E18A
  FFF1E16B  6126              cmp     #2, r6
  FFF1E16D  201D              beq.b   loc_FFF1E18A  ; XREF OUT: 0xFFF1E18A:loc_FFF1E18A
  FFF1E16F  75563C            cmp     #3Ch, r6 ; '<'
  FFF1E172  2018              beq.b   loc_FFF1E18A  ; XREF OUT: 0xFFF1E18A:loc_FFF1E18A
  FFF1E174  75563D            cmp     #3Dh, r6 ; '='
  FFF1E177  2013              beq.b   loc_FFF1E18A  ; XREF OUT: 0xFFF1E18A:loc_FFF1E18A
  FFF1E179  6146              cmp     #4, r6
  FFF1E17B  211C              bne.b   loc_FFF1E197  ; XREF OUT: 0xFFF1E197:loc_FFF1E197
  FFF1E17D  39BE2E            bsr.w   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1E180  6101              cmp     #0, r1
  FFF1E182  2115              bne.b   loc_FFF1E197  ; XREF OUT: 0xFFF1E197:loc_FFF1E197
  FFF1E184  05CFBEFE          bsr.a   sub_FFF0A053  ; XREF OUT: 0xFFF0A053:sub_FFF0A053
  FFF1E188  2E18              bra.b   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
loc_FFF1E18A:
  ; XREF IN: 0xFFF1E169(Code_Near_Jump), 0xFFF1E16D(Code_Near_Jump), 0xFFF1E172(Code_Near_Jump), 0xFFF1E177(Code_Near_Jump)
  FFF1E18A  FB92D8C20000      mov.l   #byte_C2D8, r9  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1E190  5A952B01          movu.b  12Bh[r9], r5
  FFF1E194  6105              cmp     #0, r5
  FFF1E196  1A                bne.s   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
loc_FFF1E197:
  ; XREF IN: 0xFFF1E17B(Code_Near_Jump), 0xFFF1E182(Code_Near_Jump)
  FFF1E197  05D0BEFE          bsr.a   sub_FFF0A067  ; XREF OUT: 0xFFF0A067:sub_FFF0A067
  FFF1E19B  6101              cmp     #0, r1
  FFF1E19D  13                beq.s   loc_FFF1E1A0  ; XREF OUT: 0xFFF1E1A0:loc_FFF1E1A0
  FFF1E19E  6618              mov.l   #1, r8
loc_FFF1E1A0:
  ; XREF IN: 0xFFF1E151(Code_Near_Jump), 0xFFF1E15B(Code_Near_Jump), 0xFFF1E165(Code_Near_Jump), 0xFFF1E188(Code_Near_Jump), 0xFFF1E196(Code_Near_Jump), 0xFFF1E19D(Code_Near_Jump)
  FFF1E1A0  6106              cmp     #0, r6
  FFF1E1A2  203D              beq.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
  FFF1E1A4  755632            cmp     #32h, r6 ; '2'
  FFF1E1A7  2907              blt.b   loc_FFF1E1AE  ; XREF OUT: 0xFFF1E1AE:loc_FFF1E1AE
  FFF1E1A9  755635            cmp     #35h, r6 ; '5'
  FFF1E1AC  2B33              ble.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
loc_FFF1E1AE:
  ; XREF IN: 0xFFF1E1A7(Code_Near_Jump)
  FFF1E1AE  755638            cmp     #38h, r6 ; '8'
  FFF1E1B1  2907              blt.b   loc_FFF1E1B8  ; XREF OUT: 0xFFF1E1B8:loc_FFF1E1B8
  FFF1E1B3  75563B            cmp     #3Bh, r6 ; ';'
  FFF1E1B6  2B29              ble.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
loc_FFF1E1B8:
  ; XREF IN: 0xFFF1E1B1(Code_Near_Jump)
  FFF1E1B8  755614            cmp     #14h, r6
  FFF1E1BB  2024              beq.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
  FFF1E1BD  755615            cmp     #15h, r6
  FFF1E1C0  201F              beq.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
  FFF1E1C2  755616            cmp     #16h, r6
  FFF1E1C5  201A              beq.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
  FFF1E1C7  755617            cmp     #17h, r6
  FFF1E1CA  2015              beq.b   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
  FFF1E1CC  6156              cmp     #5, r6
  FFF1E1CE  12                beq.s   loc_FFF1E1D8  ; XREF OUT: 0xFFF1E1D8:loc_FFF1E1D8
  FFF1E1CF  75561A            cmp     #1Ah, r6
  FFF1E1D2  16                beq.s   loc_FFF1E1D8  ; XREF OUT: 0xFFF1E1D8:loc_FFF1E1D8
  FFF1E1D3  050BF801          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
  FFF1E1D7  08                bra.s   loc_FFF1E1DF  ; XREF OUT: 0xFFF1E1DF:loc_FFF1E1DF
loc_FFF1E1D8:
  ; XREF IN: 0xFFF1E1CE(Code_Near_Jump), 0xFFF1E1D2(Code_Near_Jump)
  FFF1E1D8  0506F801          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
  FFF1E1DC  6101              cmp     #0, r1
  FFF1E1DE  1C                bne.s   loc_FFF1E1E2  ; XREF OUT: 0xFFF1E1E2:loc_FFF1E1E2
loc_FFF1E1DF:
  ; XREF IN: 0xFFF1E1A2(Code_Near_Jump), 0xFFF1E1AC(Code_Near_Jump), 0xFFF1E1B6(Code_Near_Jump), 0xFFF1E1BB(Code_Near_Jump), 0xFFF1E1C0(Code_Near_Jump), 0xFFF1E1C5(Code_Near_Jump), 0xFFF1E1CA(Code_Near_Jump), 0xFFF1E1D7(Code_Near_Jump)
  FFF1E1DF  6108              cmp     #0, r8
  FFF1E1E1  16                beq.s   loc_FFF1E1E7  ; XREF OUT: 0xFFF1E1E7:loc_FFF1E1E7
loc_FFF1E1E2:
  ; XREF IN: 0xFFF1E1DE(Code_Near_Jump)
  FFF1E1E2  6606              mov.l   #0, r6
  FFF1E1E4  381301            bra.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E1E7:
  ; XREF IN: 0xFFF1E1E1(Code_Near_Jump)
  FFF1E1E7  39542E            bsr.w   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1E1EA  6101              cmp     #0, r1
  FFF1E1EC  12                beq.s   loc_FFF1E1F6  ; XREF OUT: 0xFFF1E1F6:loc_FFF1E1F6
  FFF1E1ED  6146              cmp     #4, r6
  FFF1E1EF  1F                bne.s   loc_FFF1E1F6  ; XREF OUT: 0xFFF1E1F6:loc_FFF1E1F6
  FFF1E1F0  754610            mov.l   #10h, r6
  FFF1E1F3  380401            bra.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E1F6:
  ; XREF IN: 0xFFF1E1EC(Code_Near_Jump), 0xFFF1E1EF(Code_Near_Jump)
  FFF1E1F6  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1E1FC  75563C            cmp     #3Ch, r6 ; '<'
  FFF1E1FF  2910              blt.b   loc_FFF1E20F  ; XREF OUT: 0xFFF1E20F:loc_FFF1E20F
  FFF1E201  F056              bset    #6, [r5].b
  FFF1E203  FB5210AFF8FF      mov.l   #unk_FFF8AF10, r5  ; XREF OUT: 0xFFF8AF10:unk_FFF8AF10
  FFF1E209  FED756            movu.w  [r7, r5], r6
  FFF1E20C  38EB00            bra.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E20F:
  ; XREF IN: 0xFFF1E1FF(Code_Near_Jump)
  FFF1E20F  F05E              bclr    #6, [r5].b
  FFF1E211  755638            cmp     #38h, r6 ; '8'
  FFF1E214  2905              blt.b   loc_FFF1E219  ; XREF OUT: 0xFFF1E219:loc_FFF1E219
  FFF1E216  6067              sub     #6, r7
  FFF1E218  09                bra.s   loc_FFF1E221  ; XREF OUT: 0xFFF1E221:loc_FFF1E221
loc_FFF1E219:
  ; XREF IN: 0xFFF1E214(Code_Near_Jump)
  FFF1E219  755636            cmp     #36h, r6 ; '6'
  FFF1E21C  2909              blt.b   loc_FFF1E225  ; XREF OUT: 0xFFF1E225:loc_FFF1E225
  FFF1E21E  7177CB            add     #-35h, r7, r7
loc_FFF1E221:
  ; XREF IN: 0xFFF1E218(Code_Near_Jump)
  FFF1E221  5B77              movu.b  r7, r7
  FFF1E223  EF76              mov.l   r7, r6
loc_FFF1E225:
  ; XREF IN: 0xFFF1E21C(Code_Near_Jump)
  FFF1E225  755632            cmp     #32h, r6 ; '2'
  FFF1E228  2805              bge.b   loc_FFF1E22D  ; XREF OUT: 0xFFF1E22D:loc_FFF1E22D
  FFF1E22A  389F00            bra.w   loc_FFF1E2C9  ; XREF OUT: 0xFFF1E2C9:loc_FFF1E2C9
loc_FFF1E22D:
  ; XREF IN: 0xFFF1E228(Code_Near_Jump)
  FFF1E22D  7175CE            add     #-32h, r7, r5
  FFF1E230  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E236  FB92D8C20000      mov.l   #byte_C2D8, r9  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1E23C  C335              mov.b   r5, [r3]
  FFF1E23E  599538            movu.b  38h[r9], r5
  FFF1E241  6606              mov.l   #0, r6
  FFF1E243  6105              cmp     #0, r5
  FFF1E245  2110              bne.b   loc_FFF1E255  ; XREF OUT: 0xFFF1E255:loc_FFF1E255
  FFF1E247  599539            movu.b  39h[r9], r5
  FFF1E24A  6105              cmp     #0, r5
  FFF1E24C  19                bne.s   loc_FFF1E255  ; XREF OUT: 0xFFF1E255:loc_FFF1E255
  FFF1E24D  59953A            movu.b  3Ah[r9], r5
  FFF1E250  6105              cmp     #0, r5
  FFF1E252  3AA500            beq.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E255:
  ; XREF IN: 0xFFF1E245(Code_Near_Jump), 0xFFF1E24C(Code_Near_Jump)
  FFF1E255  393161            bsr.w   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
  FFF1E258  0586F701          bsr.a   sub_FFF3D9DE  ; XREF OUT: 0xFFF3D9DE:sub_FFF3D9DE
  FFF1E25C  050BBEFE          bsr.a   sub_FFF0A067  ; XREF OUT: 0xFFF0A067:sub_FFF0A067
  FFF1E260  6101              cmp     #0, r1
  FFF1E262  3B9500            bne.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
  FFF1E265  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1E26B  6626              mov.l   #2, r6
  FFF1E26D  F5570E            btst    #7, 0Eh[r5].b
  FFF1E270  3B8700            bne.w   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
  FFF1E273  B3D9              movu.b  0Fh[r5], r1
  FFF1E275  64F1              and     #0Fh, r1
  FFF1E277  050202FF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF1E27B  6111              cmp     #1, r1
  FFF1E27D  210D              bne.b   loc_FFF1E28A  ; XREF OUT: 0xFFF1E28A:loc_FFF1E28A
  FFF1E27F  599539            movu.b  39h[r9], r5
  FFF1E282  6105              cmp     #0, r5
  FFF1E284  16                beq.s   loc_FFF1E28A  ; XREF OUT: 0xFFF1E28A:loc_FFF1E28A
  FFF1E285  754673            mov.l   #73h, r6 ; 's'
  FFF1E288  2E6F              bra.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E28A:
  ; XREF IN: 0xFFF1E27D(Code_Near_Jump), 0xFFF1E284(Code_Near_Jump)
  FFF1E28A  6101              cmp     #0, r1
  FFF1E28C  200C              beq.b   loc_FFF1E298  ; XREF OUT: 0xFFF1E298:loc_FFF1E298
  FFF1E28E  6131              cmp     #3, r1
  FFF1E290  10                beq.s   loc_FFF1E298  ; XREF OUT: 0xFFF1E298:loc_FFF1E298
  FFF1E291  6141              cmp     #4, r1
  FFF1E293  15                beq.s   loc_FFF1E298  ; XREF OUT: 0xFFF1E298:loc_FFF1E298
  FFF1E294  6151              cmp     #5, r1
  FFF1E296  210D              bne.b   loc_FFF1E2A3  ; XREF OUT: 0xFFF1E2A3:loc_FFF1E2A3
loc_FFF1E298:
  ; XREF IN: 0xFFF1E28C(Code_Near_Jump), 0xFFF1E290(Code_Near_Jump), 0xFFF1E293(Code_Near_Jump)
  FFF1E298  599538            movu.b  38h[r9], r5
  FFF1E29B  6105              cmp     #0, r5
  FFF1E29D  16                beq.s   loc_FFF1E2A3  ; XREF OUT: 0xFFF1E2A3:loc_FFF1E2A3
  FFF1E29E  754692            mov.l   #-6Eh, r6
  FFF1E2A1  2E56              bra.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E2A3:
  ; XREF IN: 0xFFF1E296(Code_Near_Jump), 0xFFF1E29D(Code_Near_Jump)
  FFF1E2A3  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1E2A9  5DA505            movu.w  0Ah[r10], r5
  FFF1E2AC  755512            cmp     #12h, r5
  FFF1E2AF  12                beq.s   loc_FFF1E2B9  ; XREF OUT: 0xFFF1E2B9:loc_FFF1E2B9
  FFF1E2B0  755513            cmp     #13h, r5
  FFF1E2B3  16                beq.s   loc_FFF1E2B9  ; XREF OUT: 0xFFF1E2B9:loc_FFF1E2B9
  FFF1E2B4  755514            cmp     #14h, r5
  FFF1E2B7  2140              bne.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E2B9:
  ; XREF IN: 0xFFF1E2AF(Code_Near_Jump), 0xFFF1E2B3(Code_Near_Jump)
  FFF1E2B9  6121              cmp     #2, r1
  FFF1E2BB  213C              bne.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
  FFF1E2BD  59953A            movu.b  3Ah[r9], r5
  FFF1E2C0  6105              cmp     #0, r5
  FFF1E2C2  2035              beq.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
  FFF1E2C4  754683            mov.l   #-7Dh, r6
  FFF1E2C7  2E30              bra.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E2C9:
  ; XREF IN: 0xFFF1E22A(Code_Near_Jump)
  FFF1E2C9  755630            cmp     #30h, r6 ; '0'
  FFF1E2CC  290B              blt.b   loc_FFF1E2D7  ; XREF OUT: 0xFFF1E2D7:loc_FFF1E2D7
  FFF1E2CE  5B71              movu.b  r7, r1
  FFF1E2D0  39ACF7            bsr.w   sub_FFF1DA7C  ; XREF OUT: 0xFFF1DA7C:sub_FFF1DA7C
  FFF1E2D3  EF16              mov.l   r1, r6
  FFF1E2D5  2E22              bra.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E2D7:
  ; XREF IN: 0xFFF1E2CC(Code_Near_Jump)
  FFF1E2D7  755625            cmp     #25h, r6 ; '%'
  FFF1E2DA  2912              blt.b   loc_FFF1E2EC  ; XREF OUT: 0xFFF1E2EC:loc_FFF1E2EC
  FFF1E2DC  7175DB            add     #-25h, r7, r5
  FFF1E2DF  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E2E5  C335              mov.b   r5, [r3]
  FFF1E2E7  75463F            mov.l   #3Fh, r6 ; '?'
  FFF1E2EA  2E0D              bra.b   loc_FFF1E2F7  ; XREF OUT: 0xFFF1E2F7:loc_FFF1E2F7
loc_FFF1E2EC:
  ; XREF IN: 0xFFF1E2DA(Code_Near_Jump)
  FFF1E2EC  FB528AAFF8FF      mov.l   #unk_FFF8AF8A, r5  ; XREF OUT: 0xFFF8AF8A:unk_FFF8AF8A
  FFF1E2F2  5B77              movu.b  r7, r7
  FFF1E2F4  FED756            movu.w  [r7, r5], r6
loc_FFF1E2F7:
  ; XREF IN: 0xFFF1E1E4(Code_Near_Jump), 0xFFF1E1F3(Code_Near_Jump), 0xFFF1E20C(Code_Near_Jump), 0xFFF1E252(Code_Near_Jump), 0xFFF1E262(Code_Near_Jump), 0xFFF1E270(Code_Near_Jump), 0xFFF1E288(Code_Near_Jump), 0xFFF1E2A1(Code_Near_Jump), ... (+6)
  FFF1E2F7  FB7218340000      mov.l   #byte_3418, r7  ; XREF OUT: 0x00003418:byte_3418
  FFF1E2FD  D376              mov.w   r6, [r7]
  FFF1E2FF  393C2D            bsr.w   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1E302  6101              cmp     #0, r1
  FFF1E304  12                beq.s   loc_FFF1E30E  ; XREF OUT: 0xFFF1E30E:loc_FFF1E30E
  FFF1E305  FB12DABFF8FF      mov.l   #unk_FFF8BFDA, r1  ; XREF OUT: 0xFFF8BFDA:unk_FFF8BFDA
  FFF1E30B  3942F5            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E30E:
  ; XREF IN: 0xFFF1E304(Code_Near_Jump)
  FFF1E30E  FB124AC0F8FF      mov.l   #unk_FFF8C04A, r1  ; XREF OUT: 0xFFF8C04A:unk_FFF8C04A
  FFF1E314  3939F5            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E317  5C75              movu.w  [r7], r5
  FFF1E319  755512            cmp     #12h, r5
  FFF1E31C  2112              bne.b   loc_FFF1E32E  ; XREF OUT: 0xFFF1E32E:loc_FFF1E32E
  FFF1E31E  FB92D8C20000      mov.l   #byte_C2D8, r9  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1E324  5893              movu.b  [r9], r3
  FFF1E326  FB42EDB5F9FF      mov.l   #unk_FFF9B5ED, r4  ; XREF OUT: 0xFFF9B5ED:unk_FFF9B5ED
  FFF1E32C  2E16              bra.b   loc_FFF1E342  ; XREF OUT: 0xFFF1E342:loc_FFF1E342
loc_FFF1E32E:
  ; XREF IN: 0xFFF1E31C(Code_Near_Jump)
  FFF1E32E  755513            cmp     #13h, r5
  FFF1E331  2116              bne.b   loc_FFF1E347  ; XREF OUT: 0xFFF1E347:loc_FFF1E347
  FFF1E333  FB92D8C20000      mov.l   #byte_C2D8, r9  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF1E339  599301            movu.b  1[r9], r3
  FFF1E33C  FB42EDB5F9FF      mov.l   #unk_FFF9B5ED, r4  ; XREF OUT: 0xFFF9B5ED:unk_FFF9B5ED
loc_FFF1E342:
  ; XREF IN: 0xFFF1E32C(Code_Near_Jump)
  FFF1E342  FEC345            movu.b  [r3, r4], r5
  FFF1E345  D375              mov.w   r5, [r7]
loc_FFF1E347:
  ; XREF IN: 0xFFF1E331(Code_Near_Jump)
  FFF1E347  FB52588D0000      mov.l   #byte_8D58, r5  ; XREF OUT: 0x00008D58:byte_8D58
  FFF1E34D  F456              btst    #6, [r5].b
  FFF1E34F  12                beq.s   loc_FFF1E359  ; XREF OUT: 0xFFF1E359:loc_FFF1E359
  FFF1E350  FB1282BFF8FF      mov.l   #unk_FFF8BF82, r1  ; XREF OUT: 0xFFF8BF82:unk_FFF8BF82
  FFF1E356  39F7F4            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E359:
  ; XREF IN: 0xFFF1E34F(Code_Near_Jump)
  FFF1E359  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1E35F  5845              movu.b  [r4], r5
  FFF1E361  6115              cmp     #1, r5
  FFF1E363  3BD600            bne.w   loc_FFF1E439  ; XREF OUT: 0xFFF1E439:loc_FFF1E439
  FFF1E366  FB32102C0000      mov.l   #byte_2C10, r3  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1E36C  5835              movu.b  [r3], r5
  FFF1E36E  FB429AB4F8FF      mov.l   #unk_FFF8B49A, r4  ; XREF OUT: 0xFFF8B49A:unk_FFF8B49A
  FFF1E374  EF46              mov.l   r4, r6
  FFF1E376  6105              cmp     #0, r5
  FFF1E378  3B9D00            bne.w   loc_FFF1E415  ; XREF OUT: 0xFFF1E415:loc_FFF1E415
  FFF1E37B  B3B5              movu.b  0Eh[r3], r5
  FFF1E37D  6105              cmp     #0, r5
  FFF1E37F  2129              bne.b   loc_FFF1E3A8  ; XREF OUT: 0xFFF1E3A8:loc_FFF1E3A8
  FFF1E381  5C75              movu.w  [r7], r5
  FFF1E383  755544            cmp     #44h, r5 ; 'D'
  FFF1E386  2061              beq.b   loc_FFF1E3E7  ; XREF OUT: 0xFFF1E3E7:loc_FFF1E3E7
  FFF1E388  61A5              cmp     #0Ah, r5
  FFF1E38A  200C              beq.b   loc_FFF1E396  ; XREF OUT: 0xFFF1E396:loc_FFF1E396
  FFF1E38C  6175              cmp     #7, r5
  FFF1E38E  200E              beq.b   loc_FFF1E39C  ; XREF OUT: 0xFFF1E39C:loc_FFF1E39C
  FFF1E390  6185              cmp     #8, r5
  FFF1E392  2010              beq.b   loc_FFF1E3A2  ; XREF OUT: 0xFFF1E3A2:loc_FFF1E3A2
  FFF1E394  2E7E              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E396:
  ; XREF IN: 0xFFF1E38A(Code_Near_Jump)
  FFF1E396  F8792601          mov.w   #126h, [r7]
  FFF1E39A  2E78              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E39C:
  ; XREF IN: 0xFFF1E38E(Code_Near_Jump)
  FFF1E39C  F8792701          mov.w   #127h, [r7]
  FFF1E3A0  2E72              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E3A2:
  ; XREF IN: 0xFFF1E392(Code_Near_Jump)
  FFF1E3A2  F8792801          mov.w   #128h, [r7]
  FFF1E3A6  2E6C              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E3A8:
  ; XREF IN: 0xFFF1E37F(Code_Near_Jump)
  FFF1E3A8  6115              cmp     #1, r5
  FFF1E3AA  202C              beq.b   loc_FFF1E3D6  ; XREF OUT: 0xFFF1E3D6:loc_FFF1E3D6
  FFF1E3AC  6125              cmp     #2, r5
  FFF1E3AE  2028              beq.b   loc_FFF1E3D6  ; XREF OUT: 0xFFF1E3D6:loc_FFF1E3D6
  FFF1E3B0  6135              cmp     #3, r5
  FFF1E3B2  2160              bne.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
  FFF1E3B4  5C75              movu.w  [r7], r5
  FFF1E3B6  755544            cmp     #44h, r5 ; 'D'
  FFF1E3B9  202E              beq.b   loc_FFF1E3E7  ; XREF OUT: 0xFFF1E3E7:loc_FFF1E3E7
  FFF1E3BB  61A5              cmp     #0Ah, r5
  FFF1E3BD  2039              beq.b   loc_FFF1E3F6  ; XREF OUT: 0xFFF1E3F6:loc_FFF1E3F6
  FFF1E3BF  6175              cmp     #7, r5
  FFF1E3C1  2044              beq.b   loc_FFF1E405  ; XREF OUT: 0xFFF1E405:loc_FFF1E405
  FFF1E3C3  6185              cmp     #8, r5
  FFF1E3C5  214D              bne.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
  FFF1E3C7  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E3CD  F83403            mov.b   #3, [r3]
  FFF1E3D0  F8792501          mov.w   #125h, [r7]
  FFF1E3D4  2E3E              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E3D6:
  ; XREF IN: 0xFFF1E3AA(Code_Near_Jump), 0xFFF1E3AE(Code_Near_Jump)
  FFF1E3D6  5C75              movu.w  [r7], r5
  FFF1E3D8  755544            cmp     #44h, r5 ; 'D'
  FFF1E3DB  200C              beq.b   loc_FFF1E3E7  ; XREF OUT: 0xFFF1E3E7:loc_FFF1E3E7
  FFF1E3DD  61A5              cmp     #0Ah, r5
  FFF1E3DF  2017              beq.b   loc_FFF1E3F6  ; XREF OUT: 0xFFF1E3F6:loc_FFF1E3F6
  FFF1E3E1  6175              cmp     #7, r5
  FFF1E3E3  2022              beq.b   loc_FFF1E405  ; XREF OUT: 0xFFF1E405:loc_FFF1E405
  FFF1E3E5  2E2D              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E3E7:
  ; XREF IN: 0xFFF1E386(Code_Near_Jump), 0xFFF1E3B9(Code_Near_Jump), 0xFFF1E3DB(Code_Near_Jump)
  FFF1E3E7  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E3ED  F83400            mov.b   #0, [r3]
  FFF1E3F0  F8792501          mov.w   #125h, [r7]
  FFF1E3F4  2E1E              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E3F6:
  ; XREF IN: 0xFFF1E3BD(Code_Near_Jump), 0xFFF1E3DF(Code_Near_Jump)
  FFF1E3F6  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E3FC  F83401            mov.b   #1, [r3]
  FFF1E3FF  F8792501          mov.w   #125h, [r7]
  FFF1E403  2E0F              bra.b   loc_FFF1E412  ; XREF OUT: 0xFFF1E412:loc_FFF1E412
loc_FFF1E405:
  ; XREF IN: 0xFFF1E3C1(Code_Near_Jump), 0xFFF1E3E3(Code_Near_Jump)
  FFF1E405  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1E40B  F83402            mov.b   #2, [r3]
  FFF1E40E  F8792501          mov.w   #125h, [r7]
loc_FFF1E412:
  ; XREF IN: 0xFFF1E394(Code_Near_Jump), 0xFFF1E39A(Code_Near_Jump), 0xFFF1E3A0(Code_Near_Jump), 0xFFF1E3A6(Code_Near_Jump), 0xFFF1E3B2(Code_Near_Jump), 0xFFF1E3C5(Code_Near_Jump), 0xFFF1E3D4(Code_Near_Jump), 0xFFF1E3E5(Code_Near_Jump), ... (+2)
  FFF1E412  714614            add     #14h, r4, r6
loc_FFF1E415:
  ; XREF IN: 0xFFF1E378(Code_Near_Jump)
  FFF1E415  055A50FE          bsr.a   sub_FFF0346F  ; XREF OUT: 0xFFF0346F:sub_FFF0346F
  FFF1E419  6101              cmp     #0, r1
  FFF1E41B  11                beq.s   loc_FFF1E424  ; XREF OUT: 0xFFF1E424:loc_FFF1E424
  FFF1E41C  FB62CAB4F8FF      mov.l   #unk_FFF8B4CA, r6  ; XREF OUT: 0xFFF8B4CA:unk_FFF8B4CA
  FFF1E422  2E0F              bra.b   loc_FFF1E431  ; XREF OUT: 0xFFF1E431:loc_FFF1E431
loc_FFF1E424:
  ; XREF IN: 0xFFF1E41B(Code_Near_Jump)
  FFF1E424  053650FE          bsr.a   sub_FFF0345A  ; XREF OUT: 0xFFF0345A:sub_FFF0345A
  FFF1E428  6101              cmp     #0, r1
  FFF1E42A  17                beq.s   loc_FFF1E431  ; XREF OUT: 0xFFF1E431:loc_FFF1E431
  FFF1E42B  FB62C6B4F8FF      mov.l   #unk_FFF8B4C6, r6  ; XREF OUT: 0xFFF8B4C6:unk_FFF8B4C6
loc_FFF1E431:
  ; XREF IN: 0xFFF1E422(Code_Near_Jump), 0xFFF1E42A(Code_Near_Jump)
  FFF1E431  EF61              mov.l   r6, r1
  FFF1E433  391AF4            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E436  383907            bra.w   loc_FFF1EB6F  ; XREF OUT: 0xFFF1EB6F:loc_FFF1EB6F
loc_FFF1E439:
  ; XREF IN: 0xFFF1E363(Code_Near_Jump)
  FFF1E439  0544DDFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1E43D  6101              cmp     #0, r1
  FFF1E43F  200E              beq.b   loc_FFF1E44D  ; XREF OUT: 0xFFF1E44D:loc_FFF1E44D
  FFF1E441  FB12DAB4F8FF      mov.l   #unk_FFF8B4DA, r1  ; XREF OUT: 0xFFF8B4DA:unk_FFF8B4DA
  FFF1E447  3906F4            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E44A  382507            bra.w   loc_FFF1EB6F  ; XREF OUT: 0xFFF1EB6F:loc_FFF1EB6F
loc_FFF1E44D:
  ; XREF IN: 0xFFF1E43F(Code_Near_Jump)
  FFF1E44D  05808A01          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF1E451  6101              cmp     #0, r1
  FFF1E453  2023              beq.b   loc_FFF1E476  ; XREF OUT: 0xFFF1E476:loc_FFF1E476
  FFF1E455  05788A01          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF1E459  61F1              cmp     #0Fh, r1
  FFF1E45B  11                beq.s   loc_FFF1E464  ; XREF OUT: 0xFFF1E464:loc_FFF1E464
  FFF1E45C  05718A01          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF1E460  755110            cmp     #10h, r1
  FFF1E463  1A                bne.s   loc_FFF1E46D  ; XREF OUT: 0xFFF1E46D:loc_FFF1E46D
loc_FFF1E464:
  ; XREF IN: 0xFFF1E45B(Code_Near_Jump)
  FFF1E464  FB127AC0F8FF      mov.l   #unk_FFF8C07A, r1  ; XREF OUT: 0xFFF8C07A:unk_FFF8C07A
  FFF1E46A  39E3F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E46D:
  ; XREF IN: 0xFFF1E463(Code_Near_Jump)
  FFF1E46D  FB1282C0F8FF      mov.l   #unk_FFF8C082, r1  ; XREF OUT: 0xFFF8C082:unk_FFF8C082
  FFF1E473  39DAF3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E476:
  ; XREF IN: 0xFFF1E453(Code_Near_Jump)
  FFF1E476  054A2AFF          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF1E47A  6101              cmp     #0, r1
  FFF1E47C  2029              beq.b   loc_FFF1E4A5  ; XREF OUT: 0xFFF1E4A5:loc_FFF1E4A5
  FFF1E47E  05862AFF          bsr.a   sub_FFF10F04  ; XREF OUT: 0xFFF10F04:sub_FFF10F04
  FFF1E482  6101              cmp     #0, r1
  FFF1E484  10                beq.s   loc_FFF1E48C  ; XREF OUT: 0xFFF1E48C:loc_FFF1E48C
  FFF1E485  FB122AC2F8FF      mov.l   #unk_FFF8C22A, r1  ; XREF OUT: 0xFFF8C22A:unk_FFF8C22A
  FFF1E48B  0F                bra.s   loc_FFF1E492  ; XREF OUT: 0xFFF1E492:loc_FFF1E492
loc_FFF1E48C:
  ; XREF IN: 0xFFF1E484(Code_Near_Jump)
  FFF1E48C  FB1256C1F8FF      mov.l   #unk_FFF8C156, r1  ; XREF OUT: 0xFFF8C156:unk_FFF8C156
loc_FFF1E492:
  ; XREF IN: 0xFFF1E48B(Code_Near_Jump)
  FFF1E492  39BBF3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E495  05962AFF          bsr.a   sub_FFF10F2B  ; XREF OUT: 0xFFF10F2B:sub_FFF10F2B
  FFF1E499  6101              cmp     #0, r1
  FFF1E49B  12                beq.s   loc_FFF1E4A5  ; XREF OUT: 0xFFF1E4A5:loc_FFF1E4A5
  FFF1E49C  FB1242C2F8FF      mov.l   #unk_FFF8C242, r1  ; XREF OUT: 0xFFF8C242:unk_FFF8C242
  FFF1E4A2  39ABF3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E4A5:
  ; XREF IN: 0xFFF1E47C(Code_Near_Jump), 0xFFF1E49B(Code_Near_Jump)
  FFF1E4A5  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1E4AB  5DA505            movu.w  0Ah[r10], r5
  FFF1E4AE  6105              cmp     #0, r5
  FFF1E4B0  201C              beq.b   loc_FFF1E4CC  ; XREF OUT: 0xFFF1E4CC:loc_FFF1E4CC
  FFF1E4B2  6115              cmp     #1, r5
  FFF1E4B4  2018              beq.b   loc_FFF1E4CC  ; XREF OUT: 0xFFF1E4CC:loc_FFF1E4CC
  FFF1E4B6  6125              cmp     #2, r5
  FFF1E4B8  2014              beq.b   loc_FFF1E4CC  ; XREF OUT: 0xFFF1E4CC:loc_FFF1E4CC
  FFF1E4BA  755522            cmp     #22h, r5 ; '"'
  FFF1E4BD  200F              beq.b   loc_FFF1E4CC  ; XREF OUT: 0xFFF1E4CC:loc_FFF1E4CC
  FFF1E4BF  755523            cmp     #23h, r5 ; '#'
  FFF1E4C2  12                beq.s   loc_FFF1E4CC  ; XREF OUT: 0xFFF1E4CC:loc_FFF1E4CC
  FFF1E4C3  FB12EAB4F8FF      mov.l   #unk_FFF8B4EA, r1  ; XREF OUT: 0xFFF8B4EA:unk_FFF8B4EA
  FFF1E4C9  3984F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E4CC:
  ; XREF IN: 0xFFF1E4B0(Code_Near_Jump), 0xFFF1E4B4(Code_Near_Jump), 0xFFF1E4B8(Code_Near_Jump), 0xFFF1E4BD(Code_Near_Jump), 0xFFF1E4C2(Code_Near_Jump)
  FFF1E4CC  FB82BED30000      mov.l   #byte_D3BE, r8  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1E4D2  F487              btst    #7, [r8].b
  FFF1E4D4  FCDB52            scgeu.l r5
  FFF1E4D7  6105              cmp     #0, r5
  FFF1E4D9  2010              beq.b   loc_FFF1E4E9  ; XREF OUT: 0xFFF1E4E9:loc_FFF1E4E9
  FFF1E4DB  FB12F2B4F8FF      mov.l   #unk_FFF8B4F2, r1  ; XREF OUT: 0xFFF8B4F2:unk_FFF8B4F2
  FFF1E4E1  396CF3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E4E4  F487              btst    #7, [r8].b
  FFF1E4E6  FCDB52            scgeu.l r5
loc_FFF1E4E9:
  ; XREF IN: 0xFFF1E4D9(Code_Near_Jump)
  FFF1E4E9  6105              cmp     #0, r5
  FFF1E4EB  211C              bne.b   loc_FFF1E507  ; XREF OUT: 0xFFF1E507:loc_FFF1E507
  FFF1E4ED  FB42E5D50000      mov.l   #byte_D5E5, r4  ; XREF OUT: 0x0000D5E5:byte_D5E5
  FFF1E4F3  5845              movu.b  [r4], r5
  FFF1E4F5  755517            cmp     #17h, r5
  FFF1E4F8  2806              bge.b   loc_FFF1E4FE  ; XREF OUT: 0xFFF1E4FE:loc_FFF1E4FE
  FFF1E4FA  F5874A            btst    #7, 4Ah[r8].b
  FFF1E4FD  12                beq.s   loc_FFF1E507  ; XREF OUT: 0xFFF1E507:loc_FFF1E507
loc_FFF1E4FE:
  ; XREF IN: 0xFFF1E4F8(Code_Near_Jump)
  FFF1E4FE  FB12E2B4F8FF      mov.l   #unk_FFF8B4E2, r1  ; XREF OUT: 0xFFF8B4E2:unk_FFF8B4E2
  FFF1E504  3949F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E507:
  ; XREF IN: 0xFFF1E4EB(Code_Near_Jump), 0xFFF1E4FD(Code_Near_Jump)
  FFF1E507  FB72EAD50000      mov.l   #byte_D5EA, r7  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1E50D  B07D              movu.b  1[r7], r5
  FFF1E50F  64F5              and     #0Fh, r5
  FFF1E511  6185              cmp     #8, r5
  FFF1E513  1A                bne.s   loc_FFF1E51D  ; XREF OUT: 0xFFF1E51D:loc_FFF1E51D
  FFF1E514  FB12FEB4F8FF      mov.l   #unk_FFF8B4FE, r1  ; XREF OUT: 0xFFF8B4FE:unk_FFF8B4FE
  FFF1E51A  3933F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E51D:
  ; XREF IN: 0xFFF1E513(Code_Near_Jump)
  FFF1E51D  5DA505            movu.w  0Ah[r10], r5
  FFF1E520  75558D            cmp     #-73h, r5
  FFF1E523  1A                bne.s   loc_FFF1E52D  ; XREF OUT: 0xFFF1E52D:loc_FFF1E52D
  FFF1E524  FB120AB5F8FF      mov.l   #unk_FFF8B50A, r1  ; XREF OUT: 0xFFF8B50A:unk_FFF8B50A
  FFF1E52A  3923F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E52D:
  ; XREF IN: 0xFFF1E523(Code_Near_Jump)
  FFF1E52D  5DA105            movu.w  0Ah[r10], r1
  FFF1E530  05D2D801          bsr.a   sub_FFF3BE02  ; XREF OUT: 0xFFF3BE02:sub_FFF3BE02
  FFF1E534  6101              cmp     #0, r1
  FFF1E536  12                beq.s   loc_FFF1E540  ; XREF OUT: 0xFFF1E540:loc_FFF1E540
  FFF1E537  FB1212B5F8FF      mov.l   #unk_FFF8B512, r1  ; XREF OUT: 0xFFF8B512:unk_FFF8B512
  FFF1E53D  3910F3            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E540:
  ; XREF IN: 0xFFF1E536(Code_Near_Jump)
  FFF1E540  FB42A8360000      mov.l   #byte_36A8, r4  ; XREF OUT: 0x000036A8:byte_36A8
  FFF1E546  B145              movu.b  4[r4], r5
  FFF1E548  7555FF            cmp     #-1, r5
  FFF1E54B  2027              beq.b   loc_FFF1E572  ; XREF OUT: 0xFFF1E572:loc_FFF1E572
  FFF1E54D  6105              cmp     #0, r5
  FFF1E54F  19                bne.s   loc_FFF1E558  ; XREF OUT: 0xFFF1E558:loc_FFF1E558
  FFF1E550  FB1226B5F8FF      mov.l   #unk_FFF8B526, r1  ; XREF OUT: 0xFFF8B526:unk_FFF8B526
  FFF1E556  2E19              bra.b   loc_FFF1E56F  ; XREF OUT: 0xFFF1E56F:loc_FFF1E56F
loc_FFF1E558:
  ; XREF IN: 0xFFF1E54F(Code_Near_Jump)
  FFF1E558  6115              cmp     #1, r5
  FFF1E55A  19                bne.s   loc_FFF1E563  ; XREF OUT: 0xFFF1E563:loc_FFF1E563
  FFF1E55B  FB122EB5F8FF      mov.l   #unk_FFF8B52E, r1  ; XREF OUT: 0xFFF8B52E:unk_FFF8B52E
  FFF1E561  2E0E              bra.b   loc_FFF1E56F  ; XREF OUT: 0xFFF1E56F:loc_FFF1E56F
loc_FFF1E563:
  ; XREF IN: 0xFFF1E55A(Code_Near_Jump)
  FFF1E563  6125              cmp     #2, r5
  FFF1E565  14                beq.s   loc_FFF1E569  ; XREF OUT: 0xFFF1E569:loc_FFF1E569
  FFF1E566  6135              cmp     #3, r5
  FFF1E568  1A                bne.s   loc_FFF1E572  ; XREF OUT: 0xFFF1E572:loc_FFF1E572
loc_FFF1E569:
  ; XREF IN: 0xFFF1E565(Code_Near_Jump)
  FFF1E569  FB1236B5F8FF      mov.l   #unk_FFF8B536, r1  ; XREF OUT: 0xFFF8B536:unk_FFF8B536
loc_FFF1E56F:
  ; XREF IN: 0xFFF1E556(Code_Near_Jump), 0xFFF1E561(Code_Near_Jump)
  FFF1E56F  39DEF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E572:
  ; XREF IN: 0xFFF1E54B(Code_Near_Jump), 0xFFF1E568(Code_Near_Jump)
  FFF1E572  5DA405            movu.w  0Ah[r10], r4
  FFF1E575  75541F            cmp     #1Fh, r4
  FFF1E578  210E              bne.b   loc_FFF1E586  ; XREF OUT: 0xFFF1E586:loc_FFF1E586
  FFF1E57A  FB123EB5F8FF      mov.l   #unk_FFF8B53E, r1  ; XREF OUT: 0xFFF8B53E:unk_FFF8B53E
  FFF1E580  39CDF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E583  5DA405            movu.w  0Ah[r10], r4
loc_FFF1E586:
  ; XREF IN: 0xFFF1E578(Code_Near_Jump)
  FFF1E586  755420            cmp     #20h, r4 ; ' '
  FFF1E589  210E              bne.b   loc_FFF1E597  ; XREF OUT: 0xFFF1E597:loc_FFF1E597
  FFF1E58B  FB1246B5F8FF      mov.l   #unk_FFF8B546, r1  ; XREF OUT: 0xFFF8B546:unk_FFF8B546
  FFF1E591  39BCF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E594  5DA405            movu.w  0Ah[r10], r4
loc_FFF1E597:
  ; XREF IN: 0xFFF1E589(Code_Near_Jump)
  FFF1E597  755421            cmp     #21h, r4 ; '!'
  FFF1E59A  210E              bne.b   loc_FFF1E5A8  ; XREF OUT: 0xFFF1E5A8:loc_FFF1E5A8
  FFF1E59C  FB124EB5F8FF      mov.l   #unk_FFF8B54E, r1  ; XREF OUT: 0xFFF8B54E:unk_FFF8B54E
  FFF1E5A2  39ABF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E5A5  5DA405            movu.w  0Ah[r10], r4
loc_FFF1E5A8:
  ; XREF IN: 0xFFF1E59A(Code_Near_Jump)
  FFF1E5A8  61C4              cmp     #0Ch, r4
  FFF1E5AA  2118              bne.b   loc_FFF1E5C2  ; XREF OUT: 0xFFF1E5C2:loc_FFF1E5C2
  FFF1E5AC  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1E5B2  F457              btst    #7, [r5].b
  FFF1E5B4  200E              beq.b   loc_FFF1E5C2  ; XREF OUT: 0xFFF1E5C2:loc_FFF1E5C2
  FFF1E5B6  FB1256B5F8FF      mov.l   #unk_FFF8B556, r1  ; XREF OUT: 0xFFF8B556:unk_FFF8B556
  FFF1E5BC  3991F2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E5BF  5DA405            movu.w  0Ah[r10], r4
loc_FFF1E5C2:
  ; XREF IN: 0xFFF1E5AA(Code_Near_Jump), 0xFFF1E5B4(Code_Near_Jump)
  FFF1E5C2  7554A9            cmp     #-57h, r4
  FFF1E5C5  2112              bne.b   loc_FFF1E5D7  ; XREF OUT: 0xFFF1E5D7:loc_FFF1E5D7
  FFF1E5C7  055B2D03          bsr.a   sub_FFF51322  ; XREF OUT: 0xFFF51322:sub_FFF51322
  FFF1E5CB  6101              cmp     #0, r1
  FFF1E5CD  12                beq.s   loc_FFF1E5D7  ; XREF OUT: 0xFFF1E5D7:loc_FFF1E5D7
  FFF1E5CE  FB125EB5F8FF      mov.l   #unk_FFF8B55E, r1  ; XREF OUT: 0xFFF8B55E:unk_FFF8B55E
  FFF1E5D4  3979F2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E5D7:
  ; XREF IN: 0xFFF1E5C5(Code_Near_Jump), 0xFFF1E5CD(Code_Near_Jump)
  FFF1E5D7  5DA505            movu.w  0Ah[r10], r5
  FFF1E5DA  755526            cmp     #26h, r5 ; '&'
  FFF1E5DD  2129              bne.b   loc_FFF1E606  ; XREF OUT: 0xFFF1E606:loc_FFF1E606
  FFF1E5DF  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF1E5E5  5C35              movu.w  [r3], r5
  FFF1E5E7  FB42211DF8FF      mov.l   #unk_FFF81D21, r4  ; XREF OUT: 0xFFF81D21:unk_FFF81D21
  FFF1E5ED  6C55              shll    #5, r5
  FFF1E5EF  FEC545            movu.b  [r5, r4], r5
  FFF1E5F2  6115              cmp     #1, r5
  FFF1E5F4  2112              bne.b   loc_FFF1E606  ; XREF OUT: 0xFFF1E606:loc_FFF1E606
  FFF1E5F6  052C2D03          bsr.a   sub_FFF51322  ; XREF OUT: 0xFFF51322:sub_FFF51322
  FFF1E5FA  6101              cmp     #0, r1
  FFF1E5FC  12                beq.s   loc_FFF1E606  ; XREF OUT: 0xFFF1E606:loc_FFF1E606
  FFF1E5FD  FB126EB5F8FF      mov.l   #unk_FFF8B56E, r1  ; XREF OUT: 0xFFF8B56E:unk_FFF8B56E
  FFF1E603  394AF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E606:
  ; XREF IN: 0xFFF1E5DD(Code_Near_Jump), 0xFFF1E5F4(Code_Near_Jump), 0xFFF1E5FC(Code_Near_Jump)
  FFF1E606  5DA505            movu.w  0Ah[r10], r5
  FFF1E609  7555A8            cmp     #-58h, r5
  FFF1E60C  2112              bne.b   loc_FFF1E61E  ; XREF OUT: 0xFFF1E61E:loc_FFF1E61E
  FFF1E60E  05EB5603          bsr.a   sub_FFF53CF9  ; XREF OUT: 0xFFF53CF9:sub_FFF53CF9
  FFF1E612  6101              cmp     #0, r1
  FFF1E614  12                beq.s   loc_FFF1E61E  ; XREF OUT: 0xFFF1E61E:loc_FFF1E61E
  FFF1E615  FB1276B5F8FF      mov.l   #unk_FFF8B576, r1  ; XREF OUT: 0xFFF8B576:unk_FFF8B576
  FFF1E61B  3932F2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E61E:
  ; XREF IN: 0xFFF1E60C(Code_Near_Jump), 0xFFF1E614(Code_Near_Jump)
  FFF1E61E  5DA505            movu.w  0Ah[r10], r5
  FFF1E621  75558B            cmp     #-75h, r5
  FFF1E624  2112              bne.b   loc_FFF1E636  ; XREF OUT: 0xFFF1E636:loc_FFF1E636
  FFF1E626  05FECC02          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF1E62A  6111              cmp     #1, r1
  FFF1E62C  1A                bne.s   loc_FFF1E636  ; XREF OUT: 0xFFF1E636:loc_FFF1E636
  FFF1E62D  FB1286B5F8FF      mov.l   #unk_FFF8B586, r1  ; XREF OUT: 0xFFF8B586:unk_FFF8B586
  FFF1E633  391AF2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E636:
  ; XREF IN: 0xFFF1E624(Code_Near_Jump), 0xFFF1E62C(Code_Near_Jump)
  FFF1E636  5DA505            movu.w  0Ah[r10], r5
  FFF1E639  75558C            cmp     #-74h, r5
  FFF1E63C  212D              bne.b   loc_FFF1E669  ; XREF OUT: 0xFFF1E669:loc_FFF1E669
  FFF1E63E  05E6CC02          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF1E642  6111              cmp     #1, r1
  FFF1E644  2125              bne.b   loc_FFF1E669  ; XREF OUT: 0xFFF1E669:loc_FFF1E669
  FFF1E646  FB1296B5F8FF      mov.l   #unk_FFF8B596, r1  ; XREF OUT: 0xFFF8B596:unk_FFF8B596
  FFF1E64C  3901F2            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E64F  FB521AD60000      mov.l   #byte_D61A, r5  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF1E655  B0D6              movu.b  2[r5], r6
  FFF1E657  0505CE02          bsr.a   sub_FFF4B45C  ; XREF OUT: 0xFFF4B45C:sub_FFF4B45C
  FFF1E65B  6011              sub     #1, r1
  FFF1E65D  4716              cmp     r1, r6
  FFF1E65F  1A                bne.s   loc_FFF1E669  ; XREF OUT: 0xFFF1E669:loc_FFF1E669
  FFF1E660  FB12A2B5F8FF      mov.l   #unk_FFF8B5A2, r1  ; XREF OUT: 0xFFF8B5A2:unk_FFF8B5A2
  FFF1E666  39E7F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E669:
  ; XREF IN: 0xFFF1E63C(Code_Near_Jump), 0xFFF1E644(Code_Near_Jump), 0xFFF1E65F(Code_Near_Jump)
  FFF1E669  5DA505            movu.w  0Ah[r10], r5
  FFF1E66C  755524            cmp     #24h, r5 ; '$'
  FFF1E66F  2B49              ble.b   loc_FFF1E6B8  ; XREF OUT: 0xFFF1E6B8:loc_FFF1E6B8
  FFF1E671  FB12AAB5F8FF      mov.l   #unk_FFF8B5AA, r1  ; XREF OUT: 0xFFF8B5AA:unk_FFF8B5AA
  FFF1E677  39D6F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E67A  5DA505            movu.w  0Ah[r10], r5
  FFF1E67D  755529            cmp     #29h, r5 ; ')'
  FFF1E680  200E              beq.b   loc_FFF1E68E  ; XREF OUT: 0xFFF1E68E:loc_FFF1E68E
  FFF1E682  FB124AB6F8FF      mov.l   #unk_FFF8B64A, r1  ; XREF OUT: 0xFFF8B64A:unk_FFF8B64A
  FFF1E688  39C5F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E68B  5DA505            movu.w  0Ah[r10], r5
loc_FFF1E68E:
  ; XREF IN: 0xFFF1E680(Code_Near_Jump)
  FFF1E68E  755572            cmp     #72h, r5 ; 'r'
  FFF1E691  200F              beq.b   loc_FFF1E6A0  ; XREF OUT: 0xFFF1E6A0:loc_FFF1E6A0
  FFF1E693  755573            cmp     #73h, r5 ; 's'
  FFF1E696  12                beq.s   loc_FFF1E6A0  ; XREF OUT: 0xFFF1E6A0:loc_FFF1E6A0
  FFF1E697  755534            cmp     #34h, r5 ; '4'
  FFF1E69A  16                beq.s   loc_FFF1E6A0  ; XREF OUT: 0xFFF1E6A0:loc_FFF1E6A0
  FFF1E69B  755535            cmp     #35h, r5 ; '5'
  FFF1E69E  211A              bne.b   loc_FFF1E6B8  ; XREF OUT: 0xFFF1E6B8:loc_FFF1E6B8
loc_FFF1E6A0:
  ; XREF IN: 0xFFF1E691(Code_Near_Jump), 0xFFF1E696(Code_Near_Jump), 0xFFF1E69A(Code_Near_Jump)
  FFF1E6A0  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF1E6A6  5834              movu.b  [r3], r4
  FFF1E6A8  6104              cmp     #0, r4
  FFF1E6AA  200E              beq.b   loc_FFF1E6B8  ; XREF OUT: 0xFFF1E6B8:loc_FFF1E6B8
  FFF1E6AC  FB1276B6F8FF      mov.l   #unk_FFF8B676, r1  ; XREF OUT: 0xFFF8B676:unk_FFF8B676
  FFF1E6B2  399BF1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E6B5  5DA505            movu.w  0Ah[r10], r5
loc_FFF1E6B8:
  ; XREF IN: 0xFFF1E66F(Code_Near_Jump), 0xFFF1E69E(Code_Near_Jump), 0xFFF1E6AA(Code_Near_Jump)
  FFF1E6B8  75557D            cmp     #7Dh, r5 ; '}'
  FFF1E6BB  2112              bne.b   loc_FFF1E6CD  ; XREF OUT: 0xFFF1E6CD:loc_FFF1E6CD
  FFF1E6BD  056E7203          bsr.a   sub_FFF5592B  ; XREF OUT: 0xFFF5592B:sub_FFF5592B
  FFF1E6C1  6101              cmp     #0, r1
  FFF1E6C3  12                beq.s   loc_FFF1E6CD  ; XREF OUT: 0xFFF1E6CD:loc_FFF1E6CD
  FFF1E6C4  FB1282B6F8FF      mov.l   #unk_FFF8B682, r1  ; XREF OUT: 0xFFF8B682:unk_FFF8B682
  FFF1E6CA  3983F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E6CD:
  ; XREF IN: 0xFFF1E6BB(Code_Near_Jump), 0xFFF1E6C3(Code_Near_Jump)
  FFF1E6CD  5DA505            movu.w  0Ah[r10], r5
  FFF1E6D0  755526            cmp     #26h, r5 ; '&'
  FFF1E6D3  2129              bne.b   loc_FFF1E6FC  ; XREF OUT: 0xFFF1E6FC:loc_FFF1E6FC
  FFF1E6D5  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF1E6DB  5C34              movu.w  [r3], r4
  FFF1E6DD  FB52211DF8FF      mov.l   #unk_FFF81D21, r5  ; XREF OUT: 0xFFF81D21:unk_FFF81D21
  FFF1E6E3  6C54              shll    #5, r4
  FFF1E6E5  FEC454            movu.b  [r4, r5], r4
  FFF1E6E8  6124              cmp     #2, r4
  FFF1E6EA  2112              bne.b   loc_FFF1E6FC  ; XREF OUT: 0xFFF1E6FC:loc_FFF1E6FC
  FFF1E6EC  053F7203          bsr.a   sub_FFF5592B  ; XREF OUT: 0xFFF5592B:sub_FFF5592B
  FFF1E6F0  6101              cmp     #0, r1
  FFF1E6F2  12                beq.s   loc_FFF1E6FC  ; XREF OUT: 0xFFF1E6FC:loc_FFF1E6FC
  FFF1E6F3  FB1292B6F8FF      mov.l   #unk_FFF8B692, r1  ; XREF OUT: 0xFFF8B692:unk_FFF8B692
  FFF1E6F9  3954F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E6FC:
  ; XREF IN: 0xFFF1E6D3(Code_Near_Jump), 0xFFF1E6EA(Code_Near_Jump), 0xFFF1E6F2(Code_Near_Jump)
  FFF1E6FC  5DA505            movu.w  0Ah[r10], r5
  FFF1E6FF  7555AB            cmp     #-55h, r5
  FFF1E702  2112              bne.b   loc_FFF1E714  ; XREF OUT: 0xFFF1E714:loc_FFF1E714
  FFF1E704  0520F200          bsr.a   sub_FFF2D924  ; XREF OUT: 0xFFF2D924:sub_FFF2D924
  FFF1E708  6101              cmp     #0, r1
  FFF1E70A  12                beq.s   loc_FFF1E714  ; XREF OUT: 0xFFF1E714:loc_FFF1E714
  FFF1E70B  FB129AB6F8FF      mov.l   #unk_FFF8B69A, r1  ; XREF OUT: 0xFFF8B69A:unk_FFF8B69A
  FFF1E711  393CF1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E714:
  ; XREF IN: 0xFFF1E702(Code_Near_Jump), 0xFFF1E70A(Code_Near_Jump)
  FFF1E714  5DA505            movu.w  0Ah[r10], r5
  FFF1E717  6165              cmp     #6, r5
  FFF1E719  10                beq.s   loc_FFF1E721  ; XREF OUT: 0xFFF1E721:loc_FFF1E721
  FFF1E71A  6155              cmp     #5, r5
  FFF1E71C  15                beq.s   loc_FFF1E721  ; XREF OUT: 0xFFF1E721:loc_FFF1E721
  FFF1E71D  6135              cmp     #3, r5
  FFF1E71F  2124              bne.b   loc_FFF1E743  ; XREF OUT: 0xFFF1E743:loc_FFF1E743
loc_FFF1E721:
  ; XREF IN: 0xFFF1E719(Code_Near_Jump), 0xFFF1E71C(Code_Near_Jump)
  FFF1E721  FB12AAB6F8FF      mov.l   #unk_FFF8B6AA, r1  ; XREF OUT: 0xFFF8B6AA:unk_FFF8B6AA
  FFF1E727  3926F1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E72A  5DA505            movu.w  0Ah[r10], r5
  FFF1E72D  6155              cmp     #5, r5
  FFF1E72F  18                bne.s   loc_FFF1E737  ; XREF OUT: 0xFFF1E737:loc_FFF1E737
  FFF1E730  FB126AB7F8FF      mov.l   #unk_FFF8B76A, r1  ; XREF OUT: 0xFFF8B76A:unk_FFF8B76A
  FFF1E736  0A                bra.s   loc_FFF1E740  ; XREF OUT: 0xFFF1E740:loc_FFF1E740
loc_FFF1E737:
  ; XREF IN: 0xFFF1E72F(Code_Near_Jump)
  FFF1E737  6135              cmp     #3, r5
  FFF1E739  1A                bne.s   loc_FFF1E743  ; XREF OUT: 0xFFF1E743:loc_FFF1E743
  FFF1E73A  FB128AB7F8FF      mov.l   #unk_FFF8B78A, r1  ; XREF OUT: 0xFFF8B78A:unk_FFF8B78A
loc_FFF1E740:
  ; XREF IN: 0xFFF1E736(Code_Near_Jump)
  FFF1E740  390DF1            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E743:
  ; XREF IN: 0xFFF1E71F(Code_Near_Jump), 0xFFF1E739(Code_Near_Jump)
  FFF1E743  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF1E749  5845              movu.b  [r4], r5
  FFF1E74B  6115              cmp     #1, r5
  FFF1E74D  12                beq.s   loc_FFF1E757  ; XREF OUT: 0xFFF1E757:loc_FFF1E757
  FFF1E74E  FB12A2B7F8FF      mov.l   #unk_FFF8B7A2, r1  ; XREF OUT: 0xFFF8B7A2:unk_FFF8B7A2
  FFF1E754  39F9F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E757:
  ; XREF IN: 0xFFF1E74D(Code_Near_Jump)
  FFF1E757  B271              movu.b  8[r7], r1
  FFF1E759  F57709            btst    #7, 9[r7].b
  FFF1E75C  FCDB22            scgeu.l r2
  FFF1E75F  64F1              and     #0Fh, r1
  FFF1E761  0526FDFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF1E765  B273              movu.b  8[r7], r3
  FFF1E767  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF1E76D  EF12              mov.l   r1, r2
  FFF1E76F  6843              shlr    #4, r3
  FFF1E771  5851              movu.b  [r5], r1
  FFF1E773  5B33              movu.b  r3, r3
  FFF1E775  05ABC1FF          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF1E779  7551FF            cmp     #-1, r1
  FFF1E77C  1A                bne.s   loc_FFF1E786  ; XREF OUT: 0xFFF1E786:loc_FFF1E786
  FFF1E77D  FB12AAB7F8FF      mov.l   #unk_FFF8B7AA, r1  ; XREF OUT: 0xFFF8B7AA:unk_FFF8B7AA
  FFF1E783  39CAF0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E786:
  ; XREF IN: 0xFFF1E77C(Code_Near_Jump)
  FFF1E786  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1E78C  F456              btst    #6, [r5].b
  FFF1E78E  201B              beq.b   loc_FFF1E7A9  ; XREF OUT: 0xFFF1E7A9:loc_FFF1E7A9
  FFF1E790  05A535FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E794  6101              cmp     #0, r1
  FFF1E796  12                beq.s   loc_FFF1E7A0  ; XREF OUT: 0xFFF1E7A0:loc_FFF1E7A0
  FFF1E797  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E79D  39B0F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E7A0:
  ; XREF IN: 0xFFF1E796(Code_Near_Jump)
  FFF1E7A0  FB12B2B7F8FF      mov.l   #unk_FFF8B7B2, r1  ; XREF OUT: 0xFFF8B7B2:unk_FFF8B7B2
  FFF1E7A6  39A7F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E7A9:
  ; XREF IN: 0xFFF1E78E(Code_Near_Jump)
  FFF1E7A9  5DA505            movu.w  0Ah[r10], r5
  FFF1E7AC  6185              cmp     #8, r5
  FFF1E7AE  1A                bne.s   loc_FFF1E7B8  ; XREF OUT: 0xFFF1E7B8:loc_FFF1E7B8
  FFF1E7AF  FB12D6B7F8FF      mov.l   #unk_FFF8B7D6, r1  ; XREF OUT: 0xFFF8B7D6:unk_FFF8B7D6
  FFF1E7B5  3998F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E7B8:
  ; XREF IN: 0xFFF1E7AE(Code_Near_Jump)
  FFF1E7B8  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1E7BE  F453              btst    #3, [r5].b
  FFF1E7C0  12                beq.s   loc_FFF1E7CA  ; XREF OUT: 0xFFF1E7CA:loc_FFF1E7CA
  FFF1E7C1  FB12DEB7F8FF      mov.l   #unk_FFF8B7DE, r1  ; XREF OUT: 0xFFF8B7DE:unk_FFF8B7DE
  FFF1E7C7  3986F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E7CA:
  ; XREF IN: 0xFFF1E7C0(Code_Near_Jump)
  FFF1E7CA  5DA505            movu.w  0Ah[r10], r5
  FFF1E7CD  61B5              cmp     #0Bh, r5
  FFF1E7CF  2138              bne.b   loc_FFF1E807  ; XREF OUT: 0xFFF1E807:loc_FFF1E807
  FFF1E7D1  FB12EAB7F8FF      mov.l   #unk_FFF8B7EA, r1  ; XREF OUT: 0xFFF8B7EA:unk_FFF8B7EA
  FFF1E7D7  3976F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E7DA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1E7E0  FB1266B8F8FF      mov.l   #unk_FFF8B866, r1  ; XREF OUT: 0xFFF8B866:unk_FFF8B866
  FFF1E7E6  F55232            btst    #2, 32h[r5].b
  FFF1E7E9  2018              beq.b   loc_FFF1E801  ; XREF OUT: 0xFFF1E801:loc_FFF1E801
  FFF1E7EB  054A35FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E7EF  6101              cmp     #0, r1
  FFF1E7F1  12                beq.s   loc_FFF1E7FB  ; XREF OUT: 0xFFF1E7FB:loc_FFF1E7FB
  FFF1E7F2  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E7F8  3955F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E7FB:
  ; XREF IN: 0xFFF1E7F1(Code_Near_Jump)
  FFF1E7FB  FB126EB8F8FF      mov.l   #unk_FFF8B86E, r1  ; XREF OUT: 0xFFF8B86E:unk_FFF8B86E
loc_FFF1E801:
  ; XREF IN: 0xFFF1E7E9(Code_Near_Jump)
  FFF1E801  394CF0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E804  5DA505            movu.w  0Ah[r10], r5
loc_FFF1E807:
  ; XREF IN: 0xFFF1E7CF(Code_Near_Jump)
  FFF1E807  61C5              cmp     #0Ch, r5
  FFF1E809  1A                bne.s   loc_FFF1E813  ; XREF OUT: 0xFFF1E813:loc_FFF1E813
  FFF1E80A  FB127EB8F8FF      mov.l   #unk_FFF8B87E, r1  ; XREF OUT: 0xFFF8B87E:unk_FFF8B87E
  FFF1E810  393DF0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E813:
  ; XREF IN: 0xFFF1E809(Code_Near_Jump)
  FFF1E813  FB52C5D70000      mov.l   #byte_D7C5, r5  ; XREF OUT: 0x0000D7C5:byte_D7C5
  FFF1E819  F457              btst    #7, [r5].b
  FFF1E81B  12                beq.s   loc_FFF1E825  ; XREF OUT: 0xFFF1E825:loc_FFF1E825
  FFF1E81C  FB12F6B8F8FF      mov.l   #unk_FFF8B8F6, r1  ; XREF OUT: 0xFFF8B8F6:unk_FFF8B8F6
  FFF1E822  392BF0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E825:
  ; XREF IN: 0xFFF1E81B(Code_Near_Jump)
  FFF1E825  FB2233BF0000      mov.l   #byte_BF33, r2  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF1E82B  5825              movu.b  [r2], r5
  FFF1E82D  6105              cmp     #0, r5
  FFF1E82F  203C              beq.b   loc_FFF1E86B  ; XREF OUT: 0xFFF1E86B:loc_FFF1E86B
  FFF1E831  FB1246B9F8FF      mov.l   #unk_FFF8B946, r1  ; XREF OUT: 0xFFF8B946:unk_FFF8B946
  FFF1E837  3916F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E83A  05F1BF03          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF1E83E  6101              cmp     #0, r1
  FFF1E840  12                beq.s   loc_FFF1E84A  ; XREF OUT: 0xFFF1E84A:loc_FFF1E84A
  FFF1E841  FB1266B9F8FF      mov.l   #unk_FFF8B966, r1  ; XREF OUT: 0xFFF8B966:unk_FFF8B966
  FFF1E847  3906F0            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E84A:
  ; XREF IN: 0xFFF1E840(Code_Near_Jump)
  FFF1E84A  5DA505            movu.w  0Ah[r10], r5
  FFF1E84D  755524            cmp     #24h, r5 ; '$'
  FFF1E850  211B              bne.b   loc_FFF1E86B  ; XREF OUT: 0xFFF1E86B:loc_FFF1E86B
  FFF1E852  05E334FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E856  6101              cmp     #0, r1
  FFF1E858  12                beq.s   loc_FFF1E862  ; XREF OUT: 0xFFF1E862:loc_FFF1E862
  FFF1E859  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E85F  39EEEF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E862:
  ; XREF IN: 0xFFF1E858(Code_Near_Jump)
  FFF1E862  FB127EB9F8FF      mov.l   #unk_FFF8B97E, r1  ; XREF OUT: 0xFFF8B97E:unk_FFF8B97E
  FFF1E868  39E5EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E86B:
  ; XREF IN: 0xFFF1E82F(Code_Near_Jump), 0xFFF1E850(Code_Near_Jump)
  FFF1E86B  053F4D02          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF1E86F  6101              cmp     #0, r1
  FFF1E871  12                beq.s   loc_FFF1E87B  ; XREF OUT: 0xFFF1E87B:loc_FFF1E87B
  FFF1E872  FB12CAB9F8FF      mov.l   #unk_FFF8B9CA, r1  ; XREF OUT: 0xFFF8B9CA:unk_FFF8B9CA
  FFF1E878  39D5EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E87B:
  ; XREF IN: 0xFFF1E871(Code_Near_Jump)
  FFF1E87B  05A9CA02          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF1E87F  6111              cmp     #1, r1
  FFF1E881  1A                bne.s   loc_FFF1E88B  ; XREF OUT: 0xFFF1E88B:loc_FFF1E88B
  FFF1E882  FB1272BAF8FF      mov.l   #unk_FFF8BA72, r1  ; XREF OUT: 0xFFF8BA72:unk_FFF8BA72
  FFF1E888  39C5EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E88B:
  ; XREF IN: 0xFFF1E881(Code_Near_Jump)
  FFF1E88B  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF1E891  F5570B            btst    #7, 0Bh[r5].b
  FFF1E894  2015              beq.b   loc_FFF1E8A9  ; XREF OUT: 0xFFF1E8A9:loc_FFF1E8A9
  FFF1E896  FB12C2BAF8FF      mov.l   #unk_FFF8BAC2, r1  ; XREF OUT: 0xFFF8BAC2:unk_FFF8BAC2
  FFF1E89C  F5560B            btst    #6, 0Bh[r5].b
  FFF1E89F  17                beq.s   loc_FFF1E8A6  ; XREF OUT: 0xFFF1E8A6:loc_FFF1E8A6
  FFF1E8A0  FB127EBAF8FF      mov.l   #unk_FFF8BA7E, r1  ; XREF OUT: 0xFFF8BA7E:unk_FFF8BA7E
loc_FFF1E8A6:
  ; XREF IN: 0xFFF1E89F(Code_Near_Jump)
  FFF1E8A6  39A7EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E8A9:
  ; XREF IN: 0xFFF1E894(Code_Near_Jump)
  FFF1E8A9  FB525EA80000      mov.l   #byte_A85E, r5  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF1E8AF  F457              btst    #7, [r5].b
  FFF1E8B1  202C              beq.b   loc_FFF1E8DD  ; XREF OUT: 0xFFF1E8DD:loc_FFF1E8DD
  FFF1E8B3  FB1202BBF8FF      mov.l   #unk_FFF8BB02, r1  ; XREF OUT: 0xFFF8BB02:unk_FFF8BB02
  FFF1E8B9  3994EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E8BC  5DA505            movu.w  0Ah[r10], r5
  FFF1E8BF  755511            cmp     #11h, r5
  FFF1E8C2  211B              bne.b   loc_FFF1E8DD  ; XREF OUT: 0xFFF1E8DD:loc_FFF1E8DD
  FFF1E8C4  057134FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E8C8  6101              cmp     #0, r1
  FFF1E8CA  12                beq.s   loc_FFF1E8D4  ; XREF OUT: 0xFFF1E8D4:loc_FFF1E8D4
  FFF1E8CB  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E8D1  397CEF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E8D4:
  ; XREF IN: 0xFFF1E8CA(Code_Near_Jump)
  FFF1E8D4  FB120EBBF8FF      mov.l   #unk_FFF8BB0E, r1  ; XREF OUT: 0xFFF8BB0E:unk_FFF8BB0E
  FFF1E8DA  3973EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E8DD:
  ; XREF IN: 0xFFF1E8B1(Code_Near_Jump), 0xFFF1E8C2(Code_Near_Jump)
  FFF1E8DD  FB32E08C0000      mov.l   #byte_8CE0, r3  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF1E8E3  B03C              movu.b  1[r3], r4
  FFF1E8E5  5DA505            movu.w  0Ah[r10], r5
  FFF1E8E8  6104              cmp     #0, r4
  FFF1E8EA  2023              beq.b   loc_FFF1E90D  ; XREF OUT: 0xFFF1E90D:loc_FFF1E90D
  FFF1E8EC  755512            cmp     #12h, r5
  FFF1E8EF  211E              bne.b   loc_FFF1E90D  ; XREF OUT: 0xFFF1E90D:loc_FFF1E90D
  FFF1E8F1  054434FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E8F5  6101              cmp     #0, r1
  FFF1E8F7  12                beq.s   loc_FFF1E901  ; XREF OUT: 0xFFF1E901:loc_FFF1E901
  FFF1E8F8  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E8FE  394FEF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E901:
  ; XREF IN: 0xFFF1E8F7(Code_Near_Jump)
  FFF1E901  FB121ABBF8FF      mov.l   #unk_FFF8BB1A, r1  ; XREF OUT: 0xFFF8BB1A:unk_FFF8BB1A
  FFF1E907  3946EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E90A  5DA505            movu.w  0Ah[r10], r5
loc_FFF1E90D:
  ; XREF IN: 0xFFF1E8EA(Code_Near_Jump), 0xFFF1E8EF(Code_Near_Jump)
  FFF1E90D  755513            cmp     #13h, r5
  FFF1E910  1A                bne.s   loc_FFF1E91A  ; XREF OUT: 0xFFF1E91A:loc_FFF1E91A
  FFF1E911  FB1226BBF8FF      mov.l   #unk_FFF8BB26, r1  ; XREF OUT: 0xFFF8BB26:unk_FFF8BB26
  FFF1E917  3936EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E91A:
  ; XREF IN: 0xFFF1E910(Code_Near_Jump)
  FFF1E91A  05169F04          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF1E91E  6101              cmp     #0, r1
  FFF1E920  202B              beq.b   loc_FFF1E94B  ; XREF OUT: 0xFFF1E94B:loc_FFF1E94B
  FFF1E922  FB122EBBF8FF      mov.l   #unk_FFF8BB2E, r1  ; XREF OUT: 0xFFF8BB2E:unk_FFF8BB2E
  FFF1E928  3925EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E92B  5DA505            movu.w  0Ah[r10], r5
  FFF1E92E  61E5              cmp     #0Eh, r5
  FFF1E930  211B              bne.b   loc_FFF1E94B  ; XREF OUT: 0xFFF1E94B:loc_FFF1E94B
  FFF1E932  050334FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E936  6101              cmp     #0, r1
  FFF1E938  12                beq.s   loc_FFF1E942  ; XREF OUT: 0xFFF1E942:loc_FFF1E942
  FFF1E939  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E93F  390EEF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E942:
  ; XREF IN: 0xFFF1E938(Code_Near_Jump)
  FFF1E942  FB123EBBF8FF      mov.l   #unk_FFF8BB3E, r1  ; XREF OUT: 0xFFF8BB3E:unk_FFF8BB3E
  FFF1E948  3905EF            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E94B:
  ; XREF IN: 0xFFF1E920(Code_Near_Jump), 0xFFF1E930(Code_Near_Jump)
  FFF1E94B  5DA505            movu.w  0Ah[r10], r5
  FFF1E94E  61F5              cmp     #0Fh, r5
  FFF1E950  210E              bne.b   loc_FFF1E95E  ; XREF OUT: 0xFFF1E95E:loc_FFF1E95E
  FFF1E952  FB124ABBF8FF      mov.l   #unk_FFF8BB4A, r1  ; XREF OUT: 0xFFF8BB4A:unk_FFF8BB4A
  FFF1E958  39F5EE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1E95B  5DA505            movu.w  0Ah[r10], r5
loc_FFF1E95E:
  ; XREF IN: 0xFFF1E950(Code_Near_Jump)
  FFF1E95E  755538            cmp     #38h, r5 ; '8'
  FFF1E961  16                beq.s   loc_FFF1E967  ; XREF OUT: 0xFFF1E967:loc_FFF1E967
  FFF1E962  75553C            cmp     #3Ch, r5 ; '<'
  FFF1E965  2121              bne.b   loc_FFF1E986  ; XREF OUT: 0xFFF1E986:loc_FFF1E986
loc_FFF1E967:
  ; XREF IN: 0xFFF1E961(Code_Near_Jump)
  FFF1E967  0543D504          bsr.a   sub_FFF6BEAA  ; XREF OUT: 0xFFF6BEAA:sub_FFF6BEAA
  FFF1E96B  6101              cmp     #0, r1
  FFF1E96D  11                beq.s   loc_FFF1E976  ; XREF OUT: 0xFFF1E976:loc_FFF1E976
  FFF1E96E  FB1252BBF8FF      mov.l   #unk_FFF8BB52, r1  ; XREF OUT: 0xFFF8BB52:unk_FFF8BB52
  FFF1E974  2E0F              bra.b   loc_FFF1E983  ; XREF OUT: 0xFFF1E983:loc_FFF1E983
loc_FFF1E976:
  ; XREF IN: 0xFFF1E96D(Code_Near_Jump)
  FFF1E976  0555D504          bsr.a   sub_FFF6BECB  ; XREF OUT: 0xFFF6BECB:sub_FFF6BECB
  FFF1E97A  6101              cmp     #0, r1
  FFF1E97C  12                beq.s   loc_FFF1E986  ; XREF OUT: 0xFFF1E986:loc_FFF1E986
  FFF1E97D  FB1266BBF8FF      mov.l   #unk_FFF8BB66, r1  ; XREF OUT: 0xFFF8BB66:unk_FFF8BB66
loc_FFF1E983:
  ; XREF IN: 0xFFF1E974(Code_Near_Jump)
  FFF1E983  39CAEE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E986:
  ; XREF IN: 0xFFF1E965(Code_Near_Jump), 0xFFF1E97C(Code_Near_Jump)
  FFF1E986  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF1E98C  F457              btst    #7, [r5].b
  FFF1E98E  2023              beq.b   loc_FFF1E9B1  ; XREF OUT: 0xFFF1E9B1:loc_FFF1E9B1
  FFF1E990  5DA505            movu.w  0Ah[r10], r5
  FFF1E993  755519            cmp     #19h, r5
  FFF1E996  211B              bne.b   loc_FFF1E9B1  ; XREF OUT: 0xFFF1E9B1:loc_FFF1E9B1
  FFF1E998  059D33FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E99C  6101              cmp     #0, r1
  FFF1E99E  12                beq.s   loc_FFF1E9A8  ; XREF OUT: 0xFFF1E9A8:loc_FFF1E9A8
  FFF1E99F  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1E9A5  39A8EE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E9A8:
  ; XREF IN: 0xFFF1E99E(Code_Near_Jump)
  FFF1E9A8  FB127ABBF8FF      mov.l   #unk_FFF8BB7A, r1  ; XREF OUT: 0xFFF8BB7A:unk_FFF8BB7A
  FFF1E9AE  399FEE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E9B1:
  ; XREF IN: 0xFFF1E98E(Code_Near_Jump), 0xFFF1E996(Code_Near_Jump)
  FFF1E9B1  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF1E9B7  5845              movu.b  [r4], r5
  FFF1E9B9  6105              cmp     #0, r5
  FFF1E9BB  12                beq.s   loc_FFF1E9C5  ; XREF OUT: 0xFFF1E9C5:loc_FFF1E9C5
  FFF1E9BC  FB129EBBF8FF      mov.l   #unk_FFF8BB9E, r1  ; XREF OUT: 0xFFF8BB9E:unk_FFF8BB9E
  FFF1E9C2  398BEE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E9C5:
  ; XREF IN: 0xFFF1E9BB(Code_Near_Jump)
  FFF1E9C5  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF1E9CB  F457              btst    #7, [r5].b
  FFF1E9CD  FCDB52            scgeu.l r5
  FFF1E9D0  EF54              mov.l   r5, r4
  FFF1E9D2  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF1E9D8  F457              btst    #7, [r5].b
  FFF1E9DA  FCDB52            scgeu.l r5
  FFF1E9DD  5745              or      r4, r5
  FFF1E9DF  12                beq.s   loc_FFF1E9E9  ; XREF OUT: 0xFFF1E9E9:loc_FFF1E9E9
  FFF1E9E0  FB12AEBBF8FF      mov.l   #unk_FFF8BBAE, r1  ; XREF OUT: 0xFFF8BBAE:unk_FFF8BBAE
  FFF1E9E6  3967EE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1E9E9:
  ; XREF IN: 0xFFF1E9DF(Code_Near_Jump)
  FFF1E9E9  05ED8301          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF1E9ED  6101              cmp     #0, r1
  FFF1E9EF  202A              beq.b   loc_FFF1EA19  ; XREF OUT: 0xFFF1EA19:loc_FFF1EA19
  FFF1E9F1  05D78301          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF1E9F5  6121              cmp     #2, r1
  FFF1E9F7  2119              bne.b   loc_FFF1EA10  ; XREF OUT: 0xFFF1EA10:loc_FFF1EA10
  FFF1E9F9  053C33FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1E9FD  6101              cmp     #0, r1
  FFF1E9FF  12                beq.s   loc_FFF1EA09  ; XREF OUT: 0xFFF1EA09:loc_FFF1EA09
  FFF1EA00  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1EA06  3947EE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EA09:
  ; XREF IN: 0xFFF1E9FF(Code_Near_Jump)
  FFF1EA09  FB127EBCF8FF      mov.l   #unk_FFF8BC7E, r1  ; XREF OUT: 0xFFF8BC7E:unk_FFF8BC7E
  FFF1EA0F  0F                bra.s   loc_FFF1EA16  ; XREF OUT: 0xFFF1EA16:loc_FFF1EA16
loc_FFF1EA10:
  ; XREF IN: 0xFFF1E9F7(Code_Near_Jump)
  FFF1EA10  FB1222BEF8FF      mov.l   #unk_FFF8BE22, r1  ; XREF OUT: 0xFFF8BE22:unk_FFF8BE22
loc_FFF1EA16:
  ; XREF IN: 0xFFF1EA0F(Code_Near_Jump)
  FFF1EA16  3937EE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EA19:
  ; XREF IN: 0xFFF1E9EF(Code_Near_Jump)
  FFF1EA19  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EA1F  FB1276BCF8FF      mov.l   #unk_FFF8BC76, r1  ; XREF OUT: 0xFFF8BC76:unk_FFF8BC76
  FFF1EA25  F55732            btst    #7, 32h[r5].b
  FFF1EA28  2043              beq.b   loc_FFF1EA6B  ; XREF OUT: 0xFFF1EA6B:loc_FFF1EA6B
  FFF1EA2A  FB12BABBF8FF      mov.l   #unk_FFF8BBBA, r1  ; XREF OUT: 0xFFF8BBBA:unk_FFF8BBBA
  FFF1EA30  391DEE            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
  FFF1EA33  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EA39  595432            movu.b  32h[r5], r4
  FFF1EA3C  FDD945            shll    #19h, r4, r5
  FFF1EA3F  69C5              shlr    #1Ch, r5
  FFF1EA41  6435              and     #3, r5
  FFF1EA43  6125              cmp     #2, r5
  FFF1EA45  19                bne.s   loc_FFF1EA4E  ; XREF OUT: 0xFFF1EA4E:loc_FFF1EA4E
  FFF1EA46  FB122ABCF8FF      mov.l   #unk_FFF8BC2A, r1  ; XREF OUT: 0xFFF8BC2A:unk_FFF8BC2A
  FFF1EA4C  2E1F              bra.b   loc_FFF1EA6B  ; XREF OUT: 0xFFF1EA6B:loc_FFF1EA6B
loc_FFF1EA4E:
  ; XREF IN: 0xFFF1EA45(Code_Near_Jump)
  FFF1EA4E  F5864A            btst    #6, 4Ah[r8].b
  FFF1EA51  11                beq.s   loc_FFF1EA5A  ; XREF OUT: 0xFFF1EA5A:loc_FFF1EA5A
  FFF1EA52  FB1246BCF8FF      mov.l   #unk_FFF8BC46, r1  ; XREF OUT: 0xFFF8BC46:unk_FFF8BC46
  FFF1EA58  2E13              bra.b   loc_FFF1EA6B  ; XREF OUT: 0xFFF1EA6B:loc_FFF1EA6B
loc_FFF1EA5A:
  ; XREF IN: 0xFFF1EA51(Code_Near_Jump)
  FFF1EA5A  FB2233BF0000      mov.l   #byte_BF33, r2  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF1EA60  5825              movu.b  [r2], r5
  FFF1EA62  6105              cmp     #0, r5
  FFF1EA64  12                beq.s   loc_FFF1EA6E  ; XREF OUT: 0xFFF1EA6E:loc_FFF1EA6E
  FFF1EA65  FB1262BCF8FF      mov.l   #unk_FFF8BC62, r1  ; XREF OUT: 0xFFF8BC62:unk_FFF8BC62
loc_FFF1EA6B:
  ; XREF IN: 0xFFF1EA28(Code_Near_Jump), 0xFFF1EA4C(Code_Near_Jump), 0xFFF1EA58(Code_Near_Jump)
  FFF1EA6B  39E2ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EA6E:
  ; XREF IN: 0xFFF1EA64(Code_Near_Jump)
  FFF1EA6E  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF1EA74  5845              movu.b  [r4], r5
  FFF1EA76  6105              cmp     #0, r5
  FFF1EA78  201B              beq.b   loc_FFF1EA93  ; XREF OUT: 0xFFF1EA93:loc_FFF1EA93
  FFF1EA7A  05BB32FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1EA7E  6101              cmp     #0, r1
  FFF1EA80  12                beq.s   loc_FFF1EA8A  ; XREF OUT: 0xFFF1EA8A:loc_FFF1EA8A
  FFF1EA81  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1EA87  39C6ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EA8A:
  ; XREF IN: 0xFFF1EA80(Code_Near_Jump)
  FFF1EA8A  FB122ABFF8FF      mov.l   #unk_FFF8BF2A, r1  ; XREF OUT: 0xFFF8BF2A:unk_FFF8BF2A
  FFF1EA90  39BDED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EA93:
  ; XREF IN: 0xFFF1EA78(Code_Near_Jump)
  FFF1EA93  FB62CFC00000      mov.l   #byte_C0CF, r6  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EA99  B96D              movu.w  0Ah[r6], r5
  FFF1EA9B  755517            cmp     #17h, r5
  FFF1EA9E  1A                bne.s   loc_FFF1EAA8  ; XREF OUT: 0xFFF1EAA8:loc_FFF1EAA8
  FFF1EA9F  FB123ABFF8FF      mov.l   #unk_FFF8BF3A, r1  ; XREF OUT: 0xFFF8BF3A:unk_FFF8BF3A
  FFF1EAA5  39A8ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EAA8:
  ; XREF IN: 0xFFF1EA9E(Code_Near_Jump)
  FFF1EAA8  051DFA01          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF1EAAC  6101              cmp     #0, r1
  FFF1EAAE  201B              beq.b   loc_FFF1EAC9  ; XREF OUT: 0xFFF1EAC9:loc_FFF1EAC9
  FFF1EAB0  058532FF          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1EAB4  6101              cmp     #0, r1
  FFF1EAB6  12                beq.s   loc_FFF1EAC0  ; XREF OUT: 0xFFF1EAC0:loc_FFF1EAC0
  FFF1EAB7  FB1286C2F8FF      mov.l   #unk_FFF8C286, r1  ; XREF OUT: 0xFFF8C286:unk_FFF8C286
  FFF1EABD  3990ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EAC0:
  ; XREF IN: 0xFFF1EAB6(Code_Near_Jump)
  FFF1EAC0  FB1242BFF8FF      mov.l   #unk_FFF8BF42, r1  ; XREF OUT: 0xFFF8BF42:unk_FFF8BF42
  FFF1EAC6  3987ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EAC9:
  ; XREF IN: 0xFFF1EAAE(Code_Near_Jump)
  FFF1EAC9  B969              movu.w  0Ah[r6], r1
  FFF1EACB  0579D201          bsr.a   sub_FFF3BD44  ; XREF OUT: 0xFFF3BD44:sub_FFF3BD44
  FFF1EACF  6101              cmp     #0, r1
  FFF1EAD1  12                beq.s   loc_FFF1EADB  ; XREF OUT: 0xFFF1EADB:loc_FFF1EADB
  FFF1EAD2  FB121EB5F8FF      mov.l   #unk_FFF8B51E, r1  ; XREF OUT: 0xFFF8B51E:unk_FFF8B51E
  FFF1EAD8  3975ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EADB:
  ; XREF IN: 0xFFF1EAD1(Code_Near_Jump)
  FFF1EADB  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1EAE1  F5574A            btst    #7, 4Ah[r5].b
  FFF1EAE4  12                beq.s   loc_FFF1EAEE  ; XREF OUT: 0xFFF1EAEE:loc_FFF1EAEE
  FFF1EAE5  FB128ABFF8FF      mov.l   #unk_FFF8BF8A, r1  ; XREF OUT: 0xFFF8BF8A:unk_FFF8BF8A
  FFF1EAEB  3962ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EAEE:
  ; XREF IN: 0xFFF1EAE4(Code_Near_Jump)
  FFF1EAEE  053B70FE          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF1EAF2  6101              cmp     #0, r1
  FFF1EAF4  12                beq.s   loc_FFF1EAFE  ; XREF OUT: 0xFFF1EAFE:loc_FFF1EAFE
  FFF1EAF5  FB12BABFF8FF      mov.l   #unk_FFF8BFBA, r1  ; XREF OUT: 0xFFF8BFBA:unk_FFF8BFBA
  FFF1EAFB  3952ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EAFE:
  ; XREF IN: 0xFFF1EAF4(Code_Near_Jump)
  FFF1EAFE  05B6A104          bsr.a   sub_FFF68CB4  ; XREF OUT: 0xFFF68CB4:sub_FFF68CB4
  FFF1EB02  6101              cmp     #0, r1
  FFF1EB04  12                beq.s   loc_FFF1EB0E  ; XREF OUT: 0xFFF1EB0E:loc_FFF1EB0E
  FFF1EB05  FB124AC2F8FF      mov.l   #unk_FFF8C24A, r1  ; XREF OUT: 0xFFF8C24A:unk_FFF8C24A
  FFF1EB0B  3942ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB0E:
  ; XREF IN: 0xFFF1EB04(Code_Near_Jump)
  FFF1EB0E  0584C604          bsr.a   sub_FFF6B192  ; XREF OUT: 0xFFF6B192:sub_FFF6B192
  FFF1EB12  6101              cmp     #0, r1
  FFF1EB14  1A                bne.s   loc_FFF1EB1E  ; XREF OUT: 0xFFF1EB1E:loc_FFF1EB1E
  FFF1EB15  FB1252C2F8FF      mov.l   #unk_FFF8C252, r1  ; XREF OUT: 0xFFF8C252:unk_FFF8C252
  FFF1EB1B  3932ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB1E:
  ; XREF IN: 0xFFF1EB14(Code_Near_Jump)
  FFF1EB1E  B969              movu.w  0Ah[r6], r1
  FFF1EB20  05BBD201          bsr.a   sub_FFF3BDDB  ; XREF OUT: 0xFFF3BDDB:sub_FFF3BDDB
  FFF1EB24  6101              cmp     #0, r1
  FFF1EB26  12                beq.s   loc_FFF1EB30  ; XREF OUT: 0xFFF1EB30:loc_FFF1EB30
  FFF1EB27  FB125EC2F8FF      mov.l   #unk_FFF8C25E, r1  ; XREF OUT: 0xFFF8C25E:unk_FFF8C25E
  FFF1EB2D  3920ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB30:
  ; XREF IN: 0xFFF1EB26(Code_Near_Jump)
  FFF1EB30  05BFF202          bsr.a   sub_FFF4DDEF  ; XREF OUT: 0xFFF4DDEF:sub_FFF4DDEF
  FFF1EB34  6111              cmp     #1, r1
  FFF1EB36  1A                bne.s   loc_FFF1EB40  ; XREF OUT: 0xFFF1EB40:loc_FFF1EB40
  FFF1EB37  FB126AC2F8FF      mov.l   #unk_FFF8C26A, r1  ; XREF OUT: 0xFFF8C26A:unk_FFF8C26A
  FFF1EB3D  3910ED            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB40:
  ; XREF IN: 0xFFF1EB36(Code_Near_Jump)
  FFF1EB40  6631              mov.l   #3, r1
  FFF1EB42  053A9103          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF1EB46  6101              cmp     #0, r1
  FFF1EB48  1A                bne.s   loc_FFF1EB52  ; XREF OUT: 0xFFF1EB52:loc_FFF1EB52
  FFF1EB49  6641              mov.l   #4, r1
  FFF1EB4B  05319103          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF1EB4F  6101              cmp     #0, r1
  FFF1EB51  12                beq.s   loc_FFF1EB5B  ; XREF OUT: 0xFFF1EB5B:loc_FFF1EB5B
loc_FFF1EB52:
  ; XREF IN: 0xFFF1EB48(Code_Near_Jump)
  FFF1EB52  FB1272C2F8FF      mov.l   #unk_FFF8C272, r1  ; XREF OUT: 0xFFF8C272:unk_FFF8C272
  FFF1EB58  39F5EC            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB5B:
  ; XREF IN: 0xFFF1EB51(Code_Near_Jump)
  FFF1EB5B  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1EB61  5845              movu.b  [r4], r5
  FFF1EB63  6125              cmp     #2, r5
  FFF1EB65  1A                bne.s   loc_FFF1EB6F  ; XREF OUT: 0xFFF1EB6F:loc_FFF1EB6F
  FFF1EB66  FB127AC2F8FF      mov.l   #unk_FFF8C27A, r1  ; XREF OUT: 0xFFF8C27A:unk_FFF8C27A
  FFF1EB6C  39E1EC            bsr.w   loc_FFF1D84D  ; XREF OUT: 0xFFF1D84D:loc_FFF1D84D
loc_FFF1EB6F:
  ; XREF IN: 0xFFF1E436(Code_Near_Jump), 0xFFF1E44A(Code_Near_Jump), 0xFFF1EB65(Code_Near_Jump)
  FFF1EB6F  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1EB75  5845              movu.b  [r4], r5
  FFF1EB77  755530            cmp     #30h, r5 ; '0'
  FFF1EB7A  16                beq.s   loc_FFF1EB80  ; XREF OUT: 0xFFF1EB80:loc_FFF1EB80
  FFF1EB7B  755531            cmp     #31h, r5 ; '1'
  FFF1EB7E  2122              bne.b   loc_FFF1EBA0  ; XREF OUT: 0xFFF1EBA0:loc_FFF1EBA0
loc_FFF1EB80:
  ; XREF IN: 0xFFF1EB7A(Code_Near_Jump)
  FFF1EB80  FB4218340000      mov.l   #byte_3418, r4  ; XREF OUT: 0x00003418:byte_3418
  FFF1EB86  5C45              movu.w  [r4], r5
  FFF1EB88  6105              cmp     #0, r5
  FFF1EB8A  2013              beq.b   loc_FFF1EB9D  ; XREF OUT: 0xFFF1EB9D:loc_FFF1EB9D
  FFF1EB8C  FB22E4B10000      mov.l   #byte_B1E4, r2  ; XREF OUT: 0x0000B1E4:byte_B1E4
  FFF1EB92  FB120BAB0000      mov.l   #byte_AB0B, r1  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1EB98  6633              mov.l   #3, r3
  FFF1EB9A  7F8F              smovf
  FFF1EB9C  0C                bra.s   loc_FFF1EBA0  ; XREF OUT: 0xFFF1EBA0:loc_FFF1EBA0
loc_FFF1EB9D:
  ; XREF IN: 0xFFF1EB8A(Code_Near_Jump)
  FFF1EB9D  39D7EC            bsr.w   sub_FFF1D874  ; XREF OUT: 0xFFF1D874:sub_FFF1D874
loc_FFF1EBA0:
  ; XREF IN: 0xFFF1EB7E(Code_Near_Jump), 0xFFF1EB9C(Code_Near_Jump)
  FFF1EBA0  FB4218340000      mov.l   #byte_3418, r4  ; XREF OUT: 0x00003418:byte_3418
  FFF1EBA6  5C41              movu.w  [r4], r1
  FFF1EBA8  397DEC            bsr.w   sub_FFF1D825  ; XREF OUT: 0xFFF1D825:sub_FFF1D825
  FFF1EBAB  6F6A              popm    r6-r10
  FFF1EBAD  042370FE          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
